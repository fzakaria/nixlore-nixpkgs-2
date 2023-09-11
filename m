From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 6.5-rc7 -> 6.6-rc1
Date: Mon, 11 Sep 2023 16:03:24 +0000
Message-ID: <254551.rc1321770611@nixpkgs.nixlore.dev>
In-Reply-To: <254551.patch.62b2ff176f68@nixpkgs.nixlore.dev>
References: <254551@nixpkgs.nixlore.dev> <254551.patch.62b2ff176f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254551#discussion_r1321770611
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -603,8 +603,8 @@ let
>  
>      microcode = {
>        MICROCODE       = yes;
> -      MICROCODE_INTEL = yes;
> -      MICROCODE_AMD   = yes;
> +      MICROCODE_INTEL = whenOlder "6.6" yes; # Removed in 6.6-RC1

Not sure we need these comments — it's already pretty clear from the code, and none of the other `whenOlder`s are annotated like this.
