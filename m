From: "ink-splatters" <ink-splatters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swift on nixos can't compile hello world: error: undefined reference to '__dso_handle'
Date: Mon, 04 Dec 2023 13:10:25 +0000
Message-ID: <242779.c1838616823@nixpkgs.nixlore.dev>
In-Reply-To: <242779@nixpkgs.nixlore.dev>
References: <242779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242779#issuecomment-1838616823
X-GitHub-Login: ink-splatters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case it helps anyone:

Given the latest [nixpkgs-unstable](https://github.com/NixOS/nixpkgs/commit/0c6d8c783336a59f4c59d4a6daed6ab269c4b361) on the date:

I'm having success building rather "demanding" https://github.com/jesse-c/AppearanceNotifier
which requires among other things, `swift package` to work:

#### 1. using `nix-shell`
( **corrected**: it  was initially stated `nix shell` but that was wrong as it evaluates flake `package` attributes, being not related to development shells (AFAIK). In fact, this part has how become redundant, as it effectively matches other people's solutions from this thread)
```nix
# shell.nix
with import <nixpkgs> { }; mkShell.override { stdenv = swift.stdenv; } {
  buildInputs = with swiftPackages;[
    swift
    swiftpm
    Foundation
    darwin.apple_sdk.frameworks.AppKit
  ];
}
```
```shell
% nix-instantiate --eval '<nixpkgs>' --attr lib.version
"24.05pre554642.f5c27c6136db"
```
#### II. using flakes' development shell (`nix develop`)
```nix
# flake.nix
{
  outputs = { self, nixpkgs, flake-utils, }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell.override { stdenv = pkgs.swift.stdenv; } {
          buildInputs = with pkgs;[
            swift
            swiftpm
            swiftPackages.Foundation
            darwin.apple_sdk.frameworks.AppKit
          ];

          # https://github.com/NixOS/nix/issues/6677
          shellHook = ''
            export PS1='\n\[\033[1;32m\][nix-shell:\w]\$\[\033[0m\] '
          '';
        };
      });
}
```
```shell
$ cat flake.lock | jq '.nodes."nixpkgs".locked.rev'
"0c6d8c783336a59f4c59d4a6daed6ab269c4b361"
```
