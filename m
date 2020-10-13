From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tools: add desktopConfiguration option (to seed configuration into configuration.nix)
Date: Tue, 13 Oct 2020 01:23:21 +0000
Message-ID: <100199.rc503615456@nixpkgs.nixlore.dev>
In-Reply-To: <100199.patch.99d511124620@nixpkgs.nixlore.dev>
References: <100199@nixpkgs.nixlore.dev> <100199.patch.99d511124620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100199#discussion_r503615456
X-GitHub-Login: jtojnar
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

Maybe we could use `nixos-option`
