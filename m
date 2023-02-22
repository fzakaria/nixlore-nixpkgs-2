From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 7zz: cross-compile for mingw
Date: Wed, 22 Feb 2023 19:30:01 +0000
Message-ID: <217472.rc1114860811@nixpkgs.nixlore.dev>
In-Reply-To: <217472.rc1113237608@nixpkgs.nixlore.dev>
References: <217472@nixpkgs.nixlore.dev> <217472.rc1113237608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217472#discussion_r1114860811
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -109,7 +121,7 @@ stdenv.mkDerivation rec {
>        # the unRAR compression code is disabled by default
>        lib.optionals enableUnfree [ unfree ];
>      maintainers = with maintainers; [ anna328p peterhoeg jk ];
> -    platforms = platforms.unix;
> +    platforms = platforms.unix ++ platforms.windows;

Your question makes sense. Perhaps there should be a `platforms.mingw`, using that would have made the intention of the change clearer.
