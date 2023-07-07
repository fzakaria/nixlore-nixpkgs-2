From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: factor meta
Date: Fri, 07 Jul 2023 13:00:23 +0000
Message-ID: <242001.rc1255788710@nixpkgs.nixlore.dev>
In-Reply-To: <242001.rc1255200448@nixpkgs.nixlore.dev>
References: <242001@nixpkgs.nixlore.dev> <242001.rc1255200448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242001#discussion_r1255788710
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -391,44 +392,7 @@ mkDerivation (finalAttrs: (lib.optionalAttrs withNativeCompilation {
> [...]
> -      lovek323
> -      matthewbauer
> -    ];
> -    platforms = if variant == "macport"
> -                then lib.platforms.darwin
> -                else lib.platforms.all;
> +  meta = meta // {
>      broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);

It's probably better where it is as it's completely generic.
Let's keep the sources logic as tiny as possible.
