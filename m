From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lld_14 with clang_14 cannot use libstdc++.so.6: cannot open shared object file: No such file or directory
Date: Sat, 11 Feb 2023 08:57:16 +0000
Message-ID: <215260.c1426666005@nixpkgs.nixlore.dev>
In-Reply-To: <215260@nixpkgs.nixlore.dev>
References: <215260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215260#issuecomment-1426666005
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Working fine with following shell.
>
> ```nix
> with import <nixpkgs> { };
> pkgs.clangStdenv.mkDerivation {
>   name = "test";
>   nativeBuildInputs = with pkgs; [
>     lld
>   ];
> }
> ```
I made a nix flake that reproduces this problem:
```Nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }@inputs:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell
          {
            nativeBuildInputs = with pkgs; [
              clang_14
              lld_14
            ];
          };
      });
}
```
https://gist.github.com/inclyc/8df38510fd141965da238c6d4d6edeca
