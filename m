From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jxrlib: fix/enable for darwin
Date: Sun, 23 Aug 2020 16:22:52 +0000
Message-ID: <95625.rc475237976@nixpkgs.nixlore.dev>
In-Reply-To: <95625.rc475235468@nixpkgs.nixlore.dev>
References: <95625@nixpkgs.nixlore.dev> <95625.rc475235468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95625#discussion_r475237976
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jxrlib/default.nix b/pkgs/development/libraries/jxrlib/default.nix
> @@ -13,6 +13,12 @@ stdenv.mkDerivation rec {
>      sha256 = "0rk3hbh00nw0wgbfbqk1szrlfg3yq7w6ar16napww3nrlm9cj65w";
>    };
>  
> +  postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace Makefile \
> +      --replace '-shared' '-dynamiclib -undefined dynamic_lookup' \

As far as I can tell it's the darwin equivalent of `-shared`. `-undefined dynamic_lookup` makes the linker tolerate missing symbols that it assumes will be resolved by other libs at runtime.

I have no real knowledge of this, I discovered these with a lot of painful googling. As I was doing this, I was wishing that whatever macos gurus we had would write us a simple "macos for linux people" cheat sheet - it would do wonders for macos support.

But then I remembered that it'd all only apply until the big macos 11 shakeup, and who knows what the future will be after that...
