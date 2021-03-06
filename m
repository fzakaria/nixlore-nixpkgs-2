From: "Patagonicus" <Patagonicus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stuck with grub as the bootloader, contrary to configuration.nix
Date: Sat, 06 Mar 2021 10:38:31 +0000
Message-ID: <114827.c791909885@nixpkgs.nixlore.dev>
In-Reply-To: <114827@nixpkgs.nixlore.dev>
References: <114827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114827#issuecomment-791909885
X-GitHub-Login: Patagonicus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to use `nixos-rebuild switch --install-bootloader` (or `nixos-rebuild boot --install-bootloader`). Without that flag it should still switch the current system, but that will most likely be lost on reboot as it will update the config for systemd-boot, but not for Grub, but Grub is still installed.

`nixos-rebuild` does not reinstall the bootloader by default.
