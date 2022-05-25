From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest: 5.17.9 -> 5.18
Date: Wed, 25 May 2022 12:22:53 +0000
Message-ID: <174091.rc881587091@nixpkgs.nixlore.dev>
In-Reply-To: <174091.rc880866544@nixpkgs.nixlore.dev>
References: <174091@nixpkgs.nixlore.dev> <174091.rc880866544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174091#discussion_r881587091
X-GitHub-Login: alyssais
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

Isn't that what I'm doing here?  `whenBetween "5.2" "5.18"` means including 5.2, but not including 5.18.  So on 5.18 we only set DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT, not DEBUG_INFO.
