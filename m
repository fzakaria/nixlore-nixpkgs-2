From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build a go program with buildGoModule
Date: Fri, 21 Aug 2020 19:31:04 +0000
Message-ID: <95913.c678455712@nixpkgs.nixlore.dev>
In-Reply-To: <95913@nixpkgs.nixlore.dev>
References: <95913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95913#issuecomment-678455712
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be safe, Let me re-post the `default.nix` and `generic.nix` to this issue directly:

## `default.nix`
```nix
{ callPackage, fetchFromGitHub, fetchurl
, assetOverrides ? {}
, ... } @ args:

callPackage ./generic.nix (rec {
  version = "1.0.10";

  src = fetchFromGitHub {
    owner = "mellow-io";
    repo = "go-tun2socks";
    rev = "v${version}";
    sha256 = "0r3dcfmvhpr56qpqcp772ykmcr1m56nr3hdiwlxxj278rrr1x0p7";
  };

  vendorSha256 = "0my1qqap5nvb3man5r823yvslqh6jjvppjbdfgb2969vcv3cyzvh";

  assets = {
    # MIT licensed
    "geoip.dat" = let
      geoipRev = "202007080004";
      geoipSha256 = "1j4qg831dhxdy7brgxn4ca69cvwr3zsgizidlzasbkdn2rwai17y";
    in fetchurl {
      url = "https://github.com/v2ray/geoip/releases/download/${geoipRev}/geoip.dat";
      sha256 = geoipSha256;
    };

    # MIT licensed
    "geosite.dat" = let
      geositeRev = "20200708125309";
      geositeSha256 = "1pr4137ri3v3r880yx5sqf2p7qfn8g7s555q51x3smkjzkyrskcy";
    in fetchurl {
      url = "https://github.com/v2ray/domain-list-community/releases/download/${geositeRev}/dlc.dat";
      sha256 = geositeSha256;
    };

  } // assetOverrides;

} // args)
```

## `generic.nix`
```nix
{ lib, linkFarm, buildGoModule, runCommand, makeWrapper

# Version specific args
, version, src, assets, vendorSha256
, ... }:

let
  #assetsDrv = linkFarm "go-tun2socks-assets" (lib.mapAttrsToList (name: path: {
    #inherit name path;
  #}) assets);

  core = buildGoModule rec {
    pname = "go-tun2socks";
    inherit version src;
    inherit vendorSha256;

    doCheck = false;

    preBuild = ''
      substituteInPlace ./Makefile \
        --replace "\$(shell git describe --tags)" "v${version}"
    '';

    buildPhase = ''
      runHook preBuild

      make

      runHook postBuild
    '';

    installPhase = ''
      install -Dm755 tun2socks -t $out/bin
    '';

    runVend = true;
  };

in runCommand "go-tun2socks-${version}" {
  inherit version;

  #buildInputs = [ assetsDrv core ];
  buildInputs = [ core ];
  nativeBuildInputs = [ makeWrapper ];

} ''
  for file in ${core}/bin/*; do
    makeWrapper "$file" "$out/bin/$(basename "$file")"
  done
''
```
