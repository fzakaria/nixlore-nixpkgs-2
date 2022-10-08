From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Sat, 08 Oct 2022 22:42:01 +0000
Message-ID: <181764.rc990704423@nixpkgs.nixlore.dev>
In-Reply-To: <181764@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#discussion_r990704423
X-GitHub-Login: maralorn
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

Haskell changes look good in principle. (Can’t comment on the overall migration.)

Well, technically the `librarySystemDepends` override belong into `configuration-nix.nix` because they are permanent and will affect every version of those packages.

Only the `dontCheck` override belongs into `configuration-common.nix` because this is a temporary fix and will hopefully not be required by future versions of this package.
