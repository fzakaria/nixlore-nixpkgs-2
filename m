From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proxmox-image: add additionalDiskSpace parameter as input to make-disk-image.nix
Date: Sun, 30 Jul 2023 08:33:50 +0000
Message-ID: <246120.rc1278531221@nixpkgs.nixlore.dev>
In-Reply-To: <246120.patch.a4797351620f@nixpkgs.nixlore.dev>
References: <246120@nixpkgs.nixlore.dev> <246120.patch.a4797351620f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246120#discussion_r1278531221
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -117,6 +126,14 @@ with lib;
> [...]
> +    additionalDiskSpace = mkOption {
> +      type = types.str;
> +      default = "512M";
> +      description = lib.mdDoc ''
> +        Additional disk space to be added to the image.
> +        Defaults to 512M (Megabytes), Suffix can also be specified with `G` (gigabyte) or `K` (kilobyte).
> +        '';
> +    };

```suggestion
    additionalDiskSpace = lib.mkOption {
      type = lib.types.str;
      default = "512M";
      description = lib.mdDoc ''
        Additional disk space to be added to the image.
        Defaults to 512M (Megabytes), Suffix can also be specified with `G` (gigabyte) or `K` (kilobyte).
        '';
    };
```
