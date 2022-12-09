From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enable Multi-Gen LRU in the linux kernel config
Date: Fri, 09 Dec 2022 21:32:37 +0000
Message-ID: <205269.rc1044857621@nixpkgs.nixlore.dev>
In-Reply-To: <205269.rc1044337053@nixpkgs.nixlore.dev>
References: <205269@nixpkgs.nixlore.dev> <205269.rc1044337053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205269#discussion_r1044857621
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -930,6 +930,9 @@ let
>  
>        SCHED_CORE = whenAtLeast "5.14" yes;
>  
> +      CONFIG_LRU_GEN = { optional = true; tristate = whenAtLeast "6.1" "y"; };
> +      CONFIG_LRU_GEN_ENABLED =  { optional = true; tristate = whenAtLeast "6.1" "y"; };
> +

that worked, thanks!
