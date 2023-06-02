From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild / can't activate new config, bootctl fails due to buggy EFI.
Date: Fri, 02 Jun 2023 21:45:14 +0000
Message-ID: <221246.c1574350308@nixpkgs.nixlore.dev>
In-Reply-To: <221246@nixpkgs.nixlore.dev>
References: <221246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221246#issuecomment-1574350308
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is potentially https://github.com/systemd/systemd/issues/25359.

The user is using a nixpkgs repository which has systemd 251.12 which does not have https://github.com/systemd/systemd/pull/25368 (v253).

The user could update to 23.05 (`sudo nix-channel --add https://nixos.org/channels/nixos-23.05 nixos`) then run `nixos-rebuild switch --upgrade` which would use systemd 253 to install the bootloader.
The user could also run `nixos-rebuild switch --install-bootloader` which would avoid https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L262.
