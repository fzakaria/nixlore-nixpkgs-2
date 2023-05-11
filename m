From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use passAsFile to avoid "Argument list too long" error
Date: Thu, 11 May 2023 20:56:28 +0000
Message-ID: <231353.c1544667472@nixpkgs.nixlore.dev>
In-Reply-To: <231353@nixpkgs.nixlore.dev>
References: <231353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231353#issuecomment-1544667472
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test:

```nix
let
  pkgs = import ./. {};

  mkDrv = x:
    builtins.derivation {
      name = "a";
      builder = "/bin/sh";
      system = "x86_64-linux";
      args = ["-c" "echo ${builtins.toString x} >$out"];
    };

  os = pkgs.nixos ({ lib, pkgs, config, ... }: {
    fileSystems."/" = {
      device = "/dev/sda";
    };
    boot.loader.grub.devices = [ "/dev/sda" ];
    system.extraDependencies = lib.genList mkDrv 2800;  # good 2800, fails 2900 (~128 KiB)
  });
in
  os.toplevel
```
