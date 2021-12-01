From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] haskell.compiler.*: mark as unsupported on aarch64-darwin
Date: Wed, 01 Dec 2021 02:00:02 +0000
Message-ID: <147964.c983210184@nixpkgs.nixlore.dev>
In-Reply-To: <147964@nixpkgs.nixlore.dev>
References: <147964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147964#issuecomment-983210184
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on the latest `nixos-unstable` , trying to build the `nix-darwin` system fails.
Specifically when I try running `nix-build '<darwin>' -A system --no-out-link`.

I am also using a `aarch64-darwin` system.  One of the programs it error's on is haskell package `th-compat`.

If I try to only install the haskell program with
```shell
nix-shell -p "haskellPackages.ghcWithPackages (pkgs: [ pkgs.th-compat ])" -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz`
```
 I get the following error( see error.txt) the output of `nix log ....-th-compat-0.1.3.drv` is located in `log.txt`.

If I pick commit `558da925f33e1b4cb9469997175bf9bdd56586b0`  with command
```
nix-shell -p "haskellPackages.ghcWithPackages (pkgs: [ pkgs.th-compat ])" -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/558da925f33e1b4cb9469997175bf9bdd56586b0.tar.gz
```
 the haskell package builds successfully (and so does my system configuration).  This particular commit, only contains  some of the changes referenced in https://github.com/NixOS/nixpkgs/pull/147260/commit

[error.txt](https://github.com/NixOS/nixpkgs/files/7630088/error.txt)
[log.txt](https://github.com/NixOS/nixpkgs/files/7630090/log.txt)
