From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Fri, 19 Mar 2021 09:08:38 +0000
Message-ID: <116747.rc597512383@nixpkgs.nixlore.dev>
In-Reply-To: <116747.rc596904732@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev> <116747.rc596904732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#discussion_r597512383
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/gomobile/default.nix b/pkgs/development/mobile/gomobile/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +{ xcodeWrapperArgs ? { }
> +, xcodeWrapper ? xcodeenv.composeXcodeWrapper xcodeWrapperArgs
> +, androidPkgs ? androidenv.androidPkgs_9_0.androidsdk }:
> +
> +let
> +  inherit (stdenv) isDarwin;
> +  inherit (lib) optional strings;
> +in buildGoPackage rec {

Okay, i changed it to use `buildGoModule`.

>It generates a vendor tarball instead of a lockfile.

I see, so that's better because it makes updates easier since it doesn't require use of `vgo2nix` correct?
And I guess it also makes the `/nix/store` footprint smaller?
