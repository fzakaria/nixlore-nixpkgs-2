From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable CR50 TPM found on chromebooks
Date: Mon, 24 Apr 2023 08:12:14 +0000
Message-ID: <227912.rc1174933414@nixpkgs.nixlore.dev>
In-Reply-To: <227912.patch.423bb91f838c@nixpkgs.nixlore.dev>
References: <227912@nixpkgs.nixlore.dev> <227912.patch.423bb91f838c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227912#discussion_r1174933414
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1023,6 +1023,8 @@ let
>        CROS_EC_ISHTP = module;
>  
>        CROS_KBD_LED_BACKLIGHT = module;
> +
> +      TCG_TIS_SPI_CR50 = yes;

```suggestion
      TCG_TIS_SPI_CR50 = whenAtLeast "5.5" yes;
```
https://cateee.net/lkddb/web-lkddb/TCG_TIS_SPI_CR50.html
