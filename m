From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheStdenv: `replaceStdenv = ccacheStdenv` cause llvmPackages.stdenv could not find clang
Date: Sun, 03 Sep 2023 19:25:17 +0000
Message-ID: <243397.c1704381878@nixpkgs.nixlore.dev>
In-Reply-To: <243397@nixpkgs.nixlore.dev>
References: <243397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243397#issuecomment-1704381878
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test.nix`
```nix
{ pkgs ? import ./. { config.replaceStdenv = ({ pkgs }: pkgs.ccacheStdenv ); } }:
(pkgs.callPackage ({ llvmPackages }: pkgs.llvmPackages.stdenv.mkDerivation
{
  pname = "clang-hello";
  version = "0";
  phases = [ "installPhase" ];
  installPhase = "clang --version > $out";
})) {}
```

`nix build -f test.nix --keep-failed`

`/tmp/nix-build.../env-vars` begins with

```
declare -x AR="ar"
declare -x AS="as"
declare -x CC="gcc"
```
so it's not a llvm stdenv

maybe something to do with the stages
