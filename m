From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken "kernel.features" in linuxManualConfig
Date: Sat, 29 Apr 2023 17:28:15 +0000
Message-ID: <216529.c1528834473@nixpkgs.nixlore.dev>
In-Reply-To: <216529@nixpkgs.nixlore.dev>
References: <216529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216529#issuecomment-1528834473
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. save it to file
2. clone nixpkgs in some directory
3. apply patch to nixpkgs any way you like, for example git apply
4. use this nixpkgs in you config, for example like this:
```
{ config, pkgs, lib, ... }:


let 
  inherit (pkgs) lib buildEnv; 

  nixpkgslocal = import (fetchGit {
    url = "/home/sss/git/nix/nixpkgs";
    ref = "manualconfig_fix";
    rev = "eae52a25c6b9c7886d7db960d23324c79fd2274b";
  }) {};

 my_kernel = (nixpkgslocal.linuxManualConfig rec {
      inherit (pkgs) stdenv;
      version = "6.2.13";
      modDirVersion = "6.2.13";
      allowImportFromDerivation = true;
      src = fetchGit {
        url = "git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable";
        ref = "linux-6.2.y";
      };
      configfile = /home/sss/git/kernel/config_nixos;
      features = {
        iwlwifi = false;
        efiBootStub = true;
        needsCifsUtils = false;
        netfilterRPFilter = true;
        ia32Emulation = true;
      };
    });
in {
    ....
```

NOTE: you can find `rev` via `git log` after applying patch via `git apply`

but keep in mind, this allow to bypass checks, but seems work incorrectly..., so proper fix still required for this bug.
