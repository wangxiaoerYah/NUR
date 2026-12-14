{
  fetchurl,
  lib,
  stdenvNoCC,
}:
let
  inherit (lib) licenses maintainers platforms;

  addonId = "{aecec67f-0d10-4fa7-b7c7-609a2db280cf}";
in
stdenvNoCC.mkDerivation {
  pname = "violentmonkey";
  version = "2.50.0";

  src = fetchurl {
    url = "https://opensource.power-app.eu.org/firefox/violentmonkey-2.50.0.xpi";
    hash = "sha256-XgdEZcf90xk05bRmTj0urFQmnfV1oMDbUshD/pr9gd8=";
  };

  dontUnpack = true;
  dontBuild = true;

  passthru.addonId = addonId;

  installPhase = ''
    runHook preInstall

    dst="$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}"
    install -Dm444 "$src" "$dst/${addonId}.xpi"

    runHook postInstall
  '';

  meta = {
    description = "Userscript manager for Firefox";
    homepage = "https://violentmonkey.github.io/";
    license = licenses.mit;
    maintainers = with maintainers; [ yah ];
    platforms = platforms.all;
  };
}
