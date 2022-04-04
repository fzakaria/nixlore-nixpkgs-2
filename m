From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grub legacy: remove
Date: Mon, 04 Apr 2022 17:27:33 +0000
Message-ID: <167204.rc841979938@nixpkgs.nixlore.dev>
In-Reply-To: <167204.patch.131932345840@nixpkgs.nixlore.dev>
References: <167204@nixpkgs.nixlore.dev> <167204.patch.131932345840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167204#discussion_r841979938
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -843,6 +814,7 @@ in
>  
>          See the boot.initrd.secrets option documentation for more information.
>        '')
> +      (mkRemovedOptionModule [ "boot" "loader" "grub" "version" ] "Support for version 0.9x of GRUB was removed after being unsupported upstream for around a decade")

The default generated config had `boot.loader.grub.version = 2;`
I think we should keep the version option for now because 
if we remove it now it will cause a lot of churn for users

Let's also set it to be internal so it doesn't show in nixos option search
