From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Fri, 09 Sep 2022 16:54:10 +0000
Message-ID: <187639.rc967280864@nixpkgs.nixlore.dev>
In-Reply-To: <187639@nixpkgs.nixlore.dev>
References: <187639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187639#discussion_r967280864
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -755,18 +735,17 @@ in
>            '';
>        };
>  
> -    virtualisation.efiVars =

Please add a `mkRemovedOptionModule` for this option.
Alternatively, if this option could be important to users, you could add options that replicate the defaulting logic in the `make-disk-image.nix` parameters and use `mkRenamedOptionModule`.
