From: "arijoon" <arijoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `solc` package fails during testing phase post build
Date: Tue, 11 May 2021 15:19:48 +0000
Message-ID: <122568.c838669062@nixpkgs.nixlore.dev>
In-Reply-To: <122568@nixpkgs.nixlore.dev>
References: <122568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122568#issuecomment-838669062
X-GitHub-Login: arijoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> (import <nixpkgs> {}).lib.version 
"21.03pre269834.5852a218195"
nix-repl> (import <nixpkgs> {}).z3.version 
"4.8.10"
```
Packages defined as:
```
let
  pkgs = import <nixpkgs> {};
in
  pkgs.mkShell {
    name = "node";
    buildInputs = [
        pkgs.jq
        pkgs.nodejs-10_x
        pkgs.direnv
        pkgs.yarn
        pkgs.z3
        (pkgs.callPackage(import ./nix/evmone.nix) {})
        (pkgs.callPackage(import ./nix/solc.nix) {})
    ];
  }
```
For the time being I have created `nix/solc` which is just downloading binaries from `solc`, but I was using `pkgs.solc` in its place before
