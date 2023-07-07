From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: factor meta
Date: Fri, 07 Jul 2023 03:31:22 +0000
Message-ID: <242001.rc1255200448@nixpkgs.nixlore.dev>
In-Reply-To: <242001.patch.a062bf3d8e3f@nixpkgs.nixlore.dev>
References: <242001@nixpkgs.nixlore.dev> <242001.patch.a062bf3d8e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242001#discussion_r1255200448
X-GitHub-Login: AndersonTorres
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

Should I put this on the meta too? It would force the inclusion of stdenv onto sources logic, tho.
