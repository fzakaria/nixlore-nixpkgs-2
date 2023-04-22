From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Systemd stage 1: Unhide docs and round out assertions about unsupported features.
Date: Sat, 22 Apr 2023 11:39:28 +0000
Message-ID: <226237.c1518620277@nixpkgs.nixlore.dev>
In-Reply-To: <226237@nixpkgs.nixlore.dev>
References: <226237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226237#issuecomment-1518620277
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been happily running systemd in stage 1 for a few weeks now, but with this PR I can't rebuild my system with it enabled? Is that intentional, and I shouldn't have been running systemd stage 1 yet when using zfs?

```
error:
       Failed assertions:
       - systemd stage 1 does not support 'boot.initrd.postDeviceCommands'. Please
       convert it to analogous systemd units in 'boot.initrd.systemd'.

         Definitions:
         - /home/systems/nixpkgs/nixos/modules/tasks/filesystems/zfs.nix

       - systemd stage 1 does not support 'boot.initrd.extraUtilsCommands'. Please
       convert it to analogous systemd units in 'boot.initrd.systemd'.

         Definitions:
         - /home/systems/nixpkgs/nixos/modules/tasks/filesystems/zfs.nix

       - systemd stage 1 does not support 'boot.initrd.extraUtilsCommandsTest'. Please
       convert it to analogous systemd units in 'boot.initrd.systemd'.

         Definitions:
         - /home/systems/nixpkgs/nixos/modules/tasks/filesystems/zfs.nix
(use '--show-trace' to show detailed location information)
```
