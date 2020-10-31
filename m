From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: mark failing kernel modules broken
Date: Sat, 31 Oct 2020 14:50:04 +0000
Message-ID: <102209.c719944031@nixpkgs.nixlore.dev>
In-Reply-To: <102209@nixpkgs.nixlore.dev>
References: <102209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102209#issuecomment-719944031
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little helper to help find more broken modules not marked as broken:
```Nix
{ pkgs ? import <nixpkgs> { } }:

with builtins;
with pkgs.lib;

let
  matches = regex: str: match regex str != null;

  allLinuxPackages = filterAttrs (name: pkg:
    matches "linuxPackages.*" name &&
    !matches "linuxPackagesFor|linuxPackages_custom|linuxPackages_testing_hardened" name
  ) pkgs;

  notBroken = lpkgs: filterAttrs (name: module: !(module.meta.broken or false)) lpkgs;
in
mapAttrs (name: pkg: notBroken pkg) allLinuxPackages
```
Then run with something like:

    nix-build -A linuxPackages_4_9 /tmp/helper.nix --option max-jobs `nproc --all` --keep-going --no-build-output --arg pkgs 'import ./. { }' |& grep -E '^building|^builder'
