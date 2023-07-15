From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: use a response file with llvm-ar
Date: Sat, 15 Jul 2023 18:01:00 +0000
Message-ID: <243683.rc1264520001@nixpkgs.nixlore.dev>
In-Reply-To: <243683.rc1264517938@nixpkgs.nixlore.dev>
References: <243683@nixpkgs.nixlore.dev> <243683.rc1264517938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243683#discussion_r1264520001
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -160,9 +160,14 @@ let
>        ${if stdenv.buildPlatform.isGnu then ''
>          ar -cqs $libv8/lib/libv8.a @files
>        '' else ''
> -        cat files | while read -r file; do
> -          ar -cqS $libv8/lib/libv8.a $file
> -        done
> +        # llvm-ar supports response files, so take advantage of it if it’s available.
> +        if [ "$(basename $(readlink -f $(command -v ar)))" = "llvm-ar" ]; then

Ideally we would set `isLLVM`, but Darwin isn’t a pure-LLVM platform. Maybe someday, but that’s still a ways off.
