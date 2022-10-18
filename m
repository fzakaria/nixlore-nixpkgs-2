From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 18 Oct 2022 17:49:42 +0000
Message-ID: <191665.rc998543735@nixpkgs.nixlore.dev>
In-Reply-To: <191665@nixpkgs.nixlore.dev>
References: <191665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191665#discussion_r998543735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/makediskimage.section.md b/doc/builders/images/makediskimage.section.md
> @@ -0,0 +1,180 @@
> [...]
> +- devise a root folder based on `$PWD`
> +- preparing the contents by copying and restoring ACLs in this root folder ;
> +- load in the Nix store database all additional paths computed by `pkgs.closureInfo` in a temporary Nix store ;
> +- run `nixos-install` in a temporary folder ;
> +- transfer from the temporary store the additional paths registered to the installed NixOS ;
> +- do fancy computations for the size of the disk image based on the apparent size of the root folder ;
> +- partition the disk image using the corresponding script according to the partition table type ;
> +- format the partitions if needed ;

```suggestion
- preparing the contents by copying and restoring ACLs in this root folder
- load in the Nix store database all additional paths computed by `pkgs.closureInfo` in a temporary Nix store
- run `nixos-install` in a temporary folder
- transfer from the temporary store the additional paths registered to the installed NixOS
- do fancy computations for the size of the disk image based on the apparent size of the root folder
- partition the disk image using the corresponding script according to the partition table type
- format the partitions if needed
```
