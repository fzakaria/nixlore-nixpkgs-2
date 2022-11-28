From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snabb: fix build
Date: Mon, 28 Nov 2022 05:47:06 +0000
Message-ID: <203205.c1328572875@nixpkgs.nixlore.dev>
In-Reply-To: <203205@nixpkgs.nixlore.dev>
References: <203205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203205#issuecomment-1328572875
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey nice work @seanrmurphy!

Hey in this post-OpenStack era I think that we could prune quite a few dependencies back. The parallel build failure workaround doesn't seem needed anymore either.

Maybe something like this? (Builds okay for me.)
```nix
{ stdenv, lib, fetchFromGitHub }:

stdenv.mkDerivation rec {
  pname = "snabb";
  version = "2022.10";

  src = fetchFromGitHub {
    owner = "snabbco";
    repo = "snabb";
    rev = "v${version}";
    sha256 = "GIIW+2/1fuHTmYev/QvuO5Yb2ozbyw/45qQkym36US8=";
  };

  installPhase = ''
    mkdir -p $out/bin
    cp src/snabb $out/bin
  '';

  meta = <unchanged>;
}
```
