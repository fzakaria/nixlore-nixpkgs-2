From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Sun, 09 Oct 2022 06:48:29 +0000
Message-ID: <181764.rc990743666@nixpkgs.nixlore.dev>
In-Reply-To: <181764.rc990704423@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev> <181764.rc990704423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#discussion_r990743666
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2531,6 +2531,34 @@ self: super: {
> [...]
> +  }) super.Unixutils;
> +
> +  xmonad-utils = overrideCabal (drv: {
> +    librarySystemDepends = [
> +      pkgs.libxcrypt
> +    ];
> +  }) super.xmonad-utils;
> +

I don't think it would conflict.  `ldd path/to/binary` should tell you if libxcrypt is used.
