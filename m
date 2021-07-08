From: "orbekk" <orbekk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --install-bootloader does not add an efi boot entry
Date: Thu, 08 Jul 2021 23:45:41 +0000
Message-ID: <127827.c876812659@nixpkgs.nixlore.dev>
In-Reply-To: <127827@nixpkgs.nixlore.dev>
References: <127827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127827#issuecomment-876812659
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem too. I think this is an interaction between `nixos-rebuild` and `sudo`. When `SUDO_USER` is set, `nixos-rebuild` will execute `sudo ... switch-to-configuration` (I'm not sure what the rationale is for running sudo in this situation, but maybe there is some good reason).

The `--install-bootloader` is passed to nixos-switch-to-configuration using the environment variable `NIXOS_INSTALL_BOOTLOADER=1`, but sudo wipes out all the environment variables. This _could_ be fixed using `sudo -E`, but it may be better to avoid relying on the environment as it depends on a specific sudo configuration.

```
# As regular user.
$ sudo nixos-rebuild switch --flake ~orbekk/projects/nixos-config --install-bootloader boot
building the system configuration...
updating GRUB 2 menu...

# As root, but SUDO_USER is still set.
$ sudo -s
$ echo $SUDO_USER
orbekk
$ nixos-rebuild switch --flake ~orbekk/projects/nixos-config --install-bootloader boot
building the system configuration...
updating GRUB 2 menu...

# As root, without SUDO_USER.
$ SUDO_USER=
$ nixos-rebuild switch --flake ~orbekk/projects/nixos-config --install-bootloader boot
building the system configuration...
updating GRUB 2 menu...
installing the GRUB 2 EFI boot loader into /boot...
Installing for x86_64-efi platform.
/nix/store/s78h6wsr8lqrr6x0xb0n12wrqcdgfwdq-grub-2.06-rc1/sbin/grub-install: warning: cannot open directory `/nix/store/s78h6wsr8lqrr6x0xb0n12wrqcdgfwdq-grub-2.06-rc1/share/locale': No such file or directory.
Installation finished. No error reported.

```
