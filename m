From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: Add passthru, and change some pre/post hooks
Date: Sat, 04 Jun 2022 09:35:10 +0000
Message-ID: <175749.rc889509590@nixpkgs.nixlore.dev>
In-Reply-To: <175749.rc886910864@nixpkgs.nixlore.dev>
References: <175749@nixpkgs.nixlore.dev> <175749.rc886910864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175749#discussion_r889509590
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -9,13 +9,15 @@
>  , icu
>  , fontconfig
>  , lua
> +# Use this to override the lua environment used by sile
> +, luaEnv ? null

> new one should come first

Indeed adding the overridden `luaEnv` as the first `buildInput` works, thanks for that. I still think though that this proposal makes things much more elegant, (in general, we'd like to avoid writing things twice in the flake expression and in the expression here). Having eventually two `luaEnv` inputs seems not ideal, but I guess not harmful. Perhaps when [__structuredAttrs](https://github.com/NixOS/nixpkgs/pull/175649) will be supported in nixpkgs, we'd be able to override such inputs easily.
