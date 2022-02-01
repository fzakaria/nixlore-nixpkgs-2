From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrlichtmt: init at 1.9.0mt4; minetest: use irrlichtmt, add deprecation warning aliases for _4
Date: Tue, 01 Feb 2022 23:48:36 +0000
Message-ID: <157623.rc797157459@nixpkgs.nixlore.dev>
In-Reply-To: <157623.rc796917949@nixpkgs.nixlore.dev>
References: <157623@nixpkgs.nixlore.dev> <157623.rc796917949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157623#discussion_r797157459
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
> @@ -35,7 +38,7 @@ let
>        "-DENABLE_FREETYPE=1"
>        "-DENABLE_GETTEXT=1"
>        "-DENABLE_SYSTEM_JSONCPP=1"
> -      "-DIRRLICHT_INCLUDE_DIR=${irrlicht}/include/irrlicht"
> +      "-DIRRLICHT_INCLUDE_DIR=${irrlichtmt}/include/irrlichtmt"

I added `withTouchSupport`, which also requires rebuilding IrrlichtMT (upstream is not set up to build with touchscreen support by default), but I did test it on my Thinkpad X200 Tablet (which is the one x86 touchscreen device running NixOS I have) and it works with multitouch support and everything.
