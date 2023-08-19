From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: raindrop
Date: Sat, 19 Aug 2023 14:57:53 +0000
Message-ID: <249780.c1685022972@nixpkgs.nixlore.dev>
In-Reply-To: <249780@nixpkgs.nixlore.dev>
References: <249780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249780#issuecomment-1685022972
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done with:

```nix
{ autoPatchelfHook
, electron
, fetchurl
, lib
, makeWrapper
, squashfsTools
, stdenv
}:

stdenv.mkDerivation rec {
  pname = "raindrop";
  # curl -H 'X-Ubuntu-Series: 16' 'https://api.snapcraft.io/api/v1/snaps/details/raindrop?channel=stable' | jq '.download_url,.version'
  version = "5.6.5";
  rev = "11";

  src = fetchurl {
    url = "https://api.snapcraft.io/api/v1/snaps/download/B8ZjYQVKEem99E5WjVMGUr75feAUrnH5_${rev}.snap";
    hash = "sha256-YSWzf/da1IbwbXTiTAyLf8Ky8D+IYmcR+zCLoOKtwEE=";
  };

  nativeBuildInputs = [ autoPatchelfHook makeWrapper squashfsTools ];

  unpackPhase = ''
    runHook preUnpack
    unsquashfs "$src"
    cd squashfs-root
    if ! grep -q '${version}' meta/snap.yaml; then
      echo "Package version differs from version found in snap metadata:"
      grep 'version: ' meta/snap.yaml
      echo "While the nix package specifies: ${version}."
      echo "You probably chose the wrong revision or forgot to update the nix version."
      exit 1
    fi
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/share/applications $out/share/pixmaps/apps

    # Copy only what is needed
    cp -r resources* $out/
    cp -r locales* $out/
    cp meta/gui/raindrop.desktop $out/share/applications/
    cp meta/gui/icon.png $out/share/pixmaps/raindrop.png

    # Replace icon name in Desktop file
    sed -i 's|''${SNAP}/meta/gui/icon.png|raindrop|g' "$out/share/applications/raindrop.desktop"

    runHook postInstall
  '';

  postFixup = ''
    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
      --add-flags $out/resources/app.asar
  '';

  meta = with lib; {
    homepage = "https://raindrop.io";
    description = "All-in-one bookmark manager";
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
    license = licenses.unfree;
    maintainers = with maintainers; [ ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "raindrop";
  };
}
```

The `Login` button does not quite work though, dunno if it's a known issue. There is a workaround, need to click `About` button and log in from there, then it works just fine. I'm not submitting a PR as I'm not interested in maintaining this package, because I wouldn't use it. Maybe someone will pick it up from here.
