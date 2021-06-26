From: "noughtmare" <noughtmare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Spoofax
Date: Sat, 26 Jun 2021 18:06:58 +0000
Message-ID: <126608.c869040673@nixpkgs.nixlore.dev>
In-Reply-To: <126608@nixpkgs.nixlore.dev>
References: <126608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126608#issuecomment-869040673
X-GitHub-Login: noughtmare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work for me:

```nix
{ stdenv, lib
, fetchurl
, autoPatchelfHook
, glib
, xorg
, alsaLib
, libsecret
, gtk3
, makeWrapper
, wrapGAppsHook
}:

stdenv.mkDerivation rec {
  name = "spoofax-eclipse-${version}";
  version = "2.5.16";

  src = fetchurl {
    url = "http://artifacts.metaborg.org/service/local/repositories/releases/content/org/metaborg/org.metaborg.spoofax.eclipse.dist/${version}/org.metaborg.spoofax.eclipse.dist-${version}-linux-x64-jre.tar.gz";
    sha256 = "1n6d13qdld60gxacikyr7p664zk4n9gl00s4f8yhv045vmczpnhh";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    wrapGAppsHook
  ];

  buildInputs = [
    glib
    xorg.libX11
    xorg.libXext
    xorg.libXrender
    xorg.libXtst
    xorg.libXi
    alsaLib    
    libsecret
    makeWrapper
  ];

  unpackPhase = ''
    tar xf $src
  '';

  installPhase = ''
    mkdir -p $out/opt/
    cp -R * $out/opt/
    mkdir -p $out/bin/
    makeWrapper $out/opt/spoofax/eclipse $out/bin/eclipse \
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ glib gtk3 ]} \
      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
      --add-flags "-configuration \$HOME/.eclipse/''${productId}_$productVersion/configuration" \
  '';

  meta = with lib; {
    homepage = http://www.metaborg.org/en/latest/index.html;
    description = "Language workbench";
    platforms = platforms.linux;
  };
}
```
