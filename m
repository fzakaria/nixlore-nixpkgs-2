From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest: 5.17.9 -> 5.18
Date: Tue, 24 May 2022 19:16:23 +0000
Message-ID: <174091.rc880866544@nixpkgs.nixlore.dev>
In-Reply-To: <174091.patch.fa7ae8876f0b@nixpkgs.nixlore.dev>
References: <174091@nixpkgs.nixlore.dev> <174091.patch.fa7ae8876f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174091#discussion_r880866544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -38,8 +38,9 @@ let
>        # Necessary for BTF
>        DEBUG_INFO                = mkMerge [
>          (whenOlder "5.2" (if (features.debug or false) then yes else no))
> -        (whenAtLeast "5.2" yes)
> +        (whenBetween "5.2" "5.18" yes)

I dug up https://salsa.debian.org/kernel-team/linux/-/commit/6834606ba61e797a3bfd88731a0e8924b1566170 which means we only need to set DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT to y on 5.18.
