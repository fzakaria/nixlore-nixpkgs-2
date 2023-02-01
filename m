From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 22:29:14 +0000
Message-ID: <209870.rc1093798019@nixpkgs.nixlore.dev>
In-Reply-To: <209870.r1279925010@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.r1279925010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1093798019
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -240,6 +245,9 @@ let
>      ++ lib.optionals (langD) [
>        "--with-target-system-zlib=yes"
>      ]
> +    # stdenv's setOutputFlags puts libexec in $lib; we need it in
> +    # $out to prevent circular references between $lib and $out
> +    ++ [ "--libexecdir=${builtins.placeholder "out"}/libexec" ]

That is concerning. What flies change their locations there? What of the other changes in this PR caused files to move?I don't see `setOutputFlags` changed anywhere in this PR.
