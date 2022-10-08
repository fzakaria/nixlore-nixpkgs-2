From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Migrate from glibc's libcrypt to libxcrypt
Date: Sat, 08 Oct 2022 23:00:06 +0000
Message-ID: <181764.rc990705877@nixpkgs.nixlore.dev>
In-Reply-To: <181764.rc990704423@nixpkgs.nixlore.dev>
References: <181764@nixpkgs.nixlore.dev> <181764.rc990704423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181764#discussion_r990705877
X-GitHub-Login: sternenseemann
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

@mweinelt What happens if we start injecting `libxcrypt` into Haskell builds on our regular branch already? Would glibc take precedence? Would it conflict?
