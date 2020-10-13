From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tools: add desktopConfiguration option (to seed configuration into configuration.nix)
Date: Tue, 13 Oct 2020 02:04:13 +0000
Message-ID: <100199.rc503625063@nixpkgs.nixlore.dev>
In-Reply-To: <100199.rc503615456@nixpkgs.nixlore.dev>
References: <100199@nixpkgs.nixlore.dev> <100199.rc503615456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100199#discussion_r503625063
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-generate-config.nix b/nixos/tests/nixos-generate-config.nix
> @@ -18,9 +26,17 @@ import ./make-test-python.nix ({ lib, ... } : {
> [...]
>      # Test of if the Perl variable $bootLoaderConfig is spliced correctly:
>      machine.succeed(
>          "grep 'boot\\.loader\\.grub\\.enable = true;' /etc/nixos/configuration.nix"
>      )
> +
> +    # Test if the Perl variable $desktopConfiguration is spliced correctly
> +    machine.succeed(
> +        "grep 'services\\.xserver\\.desktopManager\\.gnome3\\.enable = true;' /etc/nixos/configuration.nix"

Sadly it seems not
```
machine: must succeed: nixos-option boot.loader.grub.enable
machine # warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
machine # warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
machine # terminate called after throwing an instance of 'nix::ThrownError'
machine #   what():  file 'nixpkgs/nixos' was not found in the Nix search path (add it using $NIX_PATH or -I), at (string):1:9
machine # [    7.913937] systemd[1]: Created slice system-systemd\x2dcoredump.slice.
```
