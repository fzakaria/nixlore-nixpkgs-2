From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Wed, 06 Oct 2021 19:22:50 +0000
Message-ID: <140792.rc723609291@nixpkgs.nixlore.dev>
In-Reply-To: <140792.patch.da5e18f1b5c1@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.patch.da5e18f1b5c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r723609291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -112,10 +112,28 @@ let
> [...]
> +          elif test -z "$IGNORE_EXISTING_IMAGE"; then
> +            cat >&2 <<EOF
> +          WARNING: Root disk image already exists at $NIX_DISK_IMAGE!
> +                   If you've rebuilt the image, you need to remove the existing
> +                   disk image for the changes to apply! To ignore this warning
> +                   and start immediately, set the IGNORE_EXISTING_IMAGE variable.
> +          EOF
> +          sleep 20

Wouldn't it be a better idea to abort here if the variable is not set instead of sleeping?
