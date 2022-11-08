From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: allow building UEFI images
Date: Tue, 08 Nov 2022 12:16:06 +0000
Message-ID: <182759.rc1016550251@nixpkgs.nixlore.dev>
In-Reply-To: <182759.patch.4729d5d7f62a@nixpkgs.nixlore.dev>
References: <182759@nixpkgs.nixlore.dev> <182759.patch.4729d5d7f62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182759#discussion_r1016550251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
> @@ -181,7 +222,19 @@ with lib;
> [...]
> +        "/dev/vda"
> +      else if supportBios then
> +        "/dev/vda"
> +      else
> +        "nodev");
> +
> +      loader.grub.efiSupport = lib.mkDefault supportEfi;
> +      loader.grub.efiInstallAsRemovable = lib.mkDefault supportEfi;

```suggestion
      loader.grub = {
        efiSupport = lib.mkDefault supportEfi;
        efiInstallAsRemovable = lib.mkDefault supportEfi;
      };
```
I personally like this more but doesn't matter.
