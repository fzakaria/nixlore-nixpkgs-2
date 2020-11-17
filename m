From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Tue, 17 Nov 2020 05:06:37 +0000
Message-ID: <98541.c728688802@nixpkgs.nixlore.dev>
In-Reply-To: <98541@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#issuecomment-728688802
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tested this with @thefloweringash on a fresh macOS BigSur (x86_64) VM.
```
sh <(curl -L https://nixos.org/nix/install) --darwin-use-unencrypted-nix-store-volume
```
worked out fine, and gave me `nix`.
```
nix-build -E '(import <nixpkgs> {}).hello.overrideAttrs (_: { HELLO = "WORLD"; })'
```
did fail as expected.
```
nix-build -I nixpkgs=https://github.com/nixos/nixpkgs/archive/master.tar.gz -E '(import <nixpkgs> {}).hello.overrideAttrs (_: { HELLO = "WORLD"; })'
```
did succeed and produce a workable `hello` executable.
