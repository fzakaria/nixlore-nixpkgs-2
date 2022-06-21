From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "hardware.nvidiaOptimus.disable = true" is broken with latest kernel
Date: Tue, 21 Jun 2022 09:56:45 +0000
Message-ID: <178420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178420
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting

    boot.kernelPackages = pkgs.linuxPackages_latest;
    hardware.nvidiaOptimus.disable = true;

in `/etc/configuration.nix` breaks the build of my `nixos-unstable` system:

~~~
root@latitude ~ # nixos-rebuild boot --upgrade
unpacking channels...
created 1 symlinks in user environment
building Nix...
building the system configuration...
error: Package ‘bbswitch-0.8-5.18.4’ in /nix/store/0y92v87b1kil4pv44s1jj9pncr6d10ka-nixos-22.11pre386147.e0a42267f73/nixos/pkgs/os-specific/linux/bbswitch/default.nix:62 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178420
