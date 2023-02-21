From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 7zz: cross-compile for mingw
Date: Tue, 21 Feb 2023 16:00:30 +0000
Message-ID: <217472.rc1113266837@nixpkgs.nixlore.dev>
In-Reply-To: <217472.rc1113237608@nixpkgs.nixlore.dev>
References: <217472@nixpkgs.nixlore.dev> <217472.rc1113237608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217472#discussion_r1113266837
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

Cygwin and MinGW are indeed very different. I don't think it matters here because `platforms.unix` already includes Cygwin.
