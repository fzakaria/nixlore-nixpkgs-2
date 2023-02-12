From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 16:55:49 +0000
Message-ID: <209870.rc1103835414@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1093798019@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1093798019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103835414
X-GitHub-Login: ghost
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

Thanks for noticing this; it is outdated and I have removed it.

It was part of an earlier revision of this PR which had `setOutputFlags=true` for gcc.  That turned out to be a huge job; I might try it as a separate PR later on.
