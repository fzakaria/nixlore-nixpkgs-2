From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: allow building UEFI images
Date: Tue, 08 Nov 2022 12:14:33 +0000
Message-ID: <182759.rc1016548177@nixpkgs.nixlore.dev>
In-Reply-To: <182759.patch.4729d5d7f62a@nixpkgs.nixlore.dev>
References: <182759@nixpkgs.nixlore.dev> <182759.patch.4729d5d7f62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182759#discussion_r1016548177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -99,6 +106,16 @@ with lib;
> [...]
> +    partitionTableType = mkOption {
> +      type = types.enum [ "efi" "hybrid" "legacy" "legacy+gpt" ];
> +      description = ''
> +        Partition table type to use. See make-disk-image.nix partitionTableType for details.
> +        Defaults to 'legacy' for 'qemuConf.bios="seabios"' (default), other bios values defaults to 'efi'.
> +        Use 'hybrid' to build grub-based hybrid bios+efi images.
> +      '';
> +      default = if config.proxmox.qemuConf.bios == "seabios" then "legacy" else "efi";

This should be duplicated in defaultText so that people see the condition on search.nixos.org
