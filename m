From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable EFI_ZBOOT for generic compression support
Date: Wed, 03 Jul 2024 19:35:03 +0000
Message-ID: <239721.rc1664658556@nixpkgs.nixlore.dev>
In-Reply-To: <239721.patch.d5c83b4a42ce@nixpkgs.nixlore.dev>
References: <239721@nixpkgs.nixlore.dev> <239721.patch.d5c83b4a42ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239721#discussion_r1664658556
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1051,6 +1051,8 @@ let
>        EFI_STUB            = yes; # EFI bootloader in the bzImage itself
>        EFI_GENERIC_STUB_INITRD_CMDLINE_LOADER =
>            whenOlder "6.2" (whenAtLeast "5.8" yes); # initrd kernel parameter for EFI
> +       # Generic compression support for EFI payloads

Can you update this comment to explain why we restrict it to aarch64 for now? Just so someone stumbling over just the file (not the discussion in the PR) understands why it's there.
