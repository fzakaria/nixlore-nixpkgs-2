From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix cross-compilation with CGO_ENABLED=1
Date: Sat, 26 Dec 2020 22:40:34 +0000
Message-ID: <107553.rc549038761@nixpkgs.nixlore.dev>
In-Reply-To: <107553.rc548923369@nixpkgs.nixlore.dev>
References: <107553@nixpkgs.nixlore.dev> <107553.rc548923369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107553#discussion_r549038761
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -145,7 +145,7 @@ let
>  
>      buildPhase = args.buildPhase or ''
>        runHook preBuild
> -
> +    '' + ''

No, thanks for spotting this!
