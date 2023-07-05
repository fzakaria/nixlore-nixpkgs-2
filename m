From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: boswars
Date: Wed, 05 Jul 2023 19:52:48 +0000
Message-ID: <241255.c1622401386@nixpkgs.nixlore.dev>
In-Reply-To: <241255@nixpkgs.nixlore.dev>
References: <241255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241255#issuecomment-1622401386
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building it from the git repo, however, it has a really convoluted, custom way of doing it.

This `autoPatchelfHook`-ed solution is the best I could come up with. It seems to work, however I don't know enough about the game to say whether or not it's working as intended. I'll leave this here, if anyone wants to try it out and/or continue working on it.
```nix
{ lib
, stdenv
, fetchurl
, autoPatchelfHook
, makeWrapper
, zlib
, libGL
, SDL
}:
let
  pname = "boswars";
  version = "2.8";
in
stdenv.mkDerivation {
  inherit pname version;
  src = fetchurl {
    url = "https://www.boswars.org/dist/releases/boswars-${version}-linux.tar.gz";
    sha256 = "sha256-YY+9pJjyMd+PEYVPbeiryKB5rZr4z94ntlYzRTHJAdg=";
  };

  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
  buildInputs = [ zlib libGL SDL ];

  installPhase = ''
    mkdir -p $out
    cp -r * $out
    makeWrapper $out/boswars $out/bin/${pname} \
          --add-flags "-d $out"
  '';
}
```
