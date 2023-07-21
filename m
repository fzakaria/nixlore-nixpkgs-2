From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux: expose `KBUILD_IMAGE` as a property of the kernel
Date: Fri, 21 Jul 2023 19:39:22 +0000
Message-ID: <244706.rc1271020181@nixpkgs.nixlore.dev>
In-Reply-To: <244706.patch.a8aabb85d7a1@nixpkgs.nixlore.dev>
References: <244706@nixpkgs.nixlore.dev> <244706.patch.a8aabb85d7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244706#discussion_r1271020181
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -894,7 +894,8 @@ let
>  
>        EFI_STUB            = yes; # EFI bootloader in the bzImage itself
>        EFI_GENERIC_STUB_INITRD_CMDLINE_LOADER =
> -          whenOlder "6.2" (whenAtLeast "5.8" yes); # initrd kernel parameter for EFI
> +        whenOlder "6.2" (whenAtLeast "5.8" yes); # initrd kernel parameter for EFI
> +      EFI_ZBOOT = whenAtLeast "6.1" yes; # Generic compression support for EFI payloads

Will be removed, this is only here for tests.
