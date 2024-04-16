From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Tue, 16 Apr 2024 20:34:08 +0000
Message-ID: <241373.rc1567912055@nixpkgs.nixlore.dev>
In-Reply-To: <241373.patch.289dd2213267@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev> <241373.patch.289dd2213267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#discussion_r1567912055
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -135,32 +135,25 @@ let
> [...]
> -            )
> -          ''
> -        )
> +      ${lib.optionalString (cfg.useNixStoreImage) ''
> +        echo "Creating Nix store image..."
> +
> +        tar --create \
> +          --absolute-names \

```
Creating Nix store image...
tar: Option --absolute-names is not supported
Usage:
  List:    tar -tf <archive-filename>
  Extract: tar -xf <archive-filename>
  Create:  tar -cf <archive-filename> [filenames...]
  Help:    tar --help
mkfs.erofs 1.7.1
<E> erofs: failed to read header block @ 0
<E> erofs: 	Could not format the device : [Error 5] Input/output error
```
On Sonoma 14.4.1 -- should this be using a nixpkgs-provided tar?
