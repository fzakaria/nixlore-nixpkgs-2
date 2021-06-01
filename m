From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-testing: update to latest 5.13-rc6
Date: Tue, 01 Jun 2021 18:09:29 +0000
Message-ID: <125082.rc643373204@nixpkgs.nixlore.dev>
In-Reply-To: <125082.patch.2ac508d578a9@nixpkgs.nixlore.dev>
References: <125082@nixpkgs.nixlore.dev> <125082.patch.2ac508d578a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125082#discussion_r643373204
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -698,8 +698,8 @@ let
>        THRUSTMASTER_FF    = yes;
>        ZEROPLUS_FF        = yes;
>  
> -      MODULE_COMPRESS    = yes;
> -      MODULE_COMPRESS_XZ = yes;
> +      MODULE_COMPRESS    = whenOlder "5.13" yes;
> +      MODULE_COMPRESS_XZ = whenOlder "5.13" yes;

why not keep the `MODULE_COMPRESS_XZ` / we still want to use xz compressed modules I think?
