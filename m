From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.4.8 -> 1.4.9
Date: Tue, 16 Mar 2021 00:49:11 +0000
Message-ID: <115625.rc594786764@nixpkgs.nixlore.dev>
In-Reply-To: <115625.rc594734973@nixpkgs.nixlore.dev>
References: <115625@nixpkgs.nixlore.dev> <115625.rc594734973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115625#discussion_r594786764
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/playtests-darwin.patch b/pkgs/tools/compression/zstd/playtests-darwin.patch
> @@ -1,18 +1,28 @@
> [...]
> -@@ -109,5 +109,2 @@ esac
> +@@ -112,17 +112,10 @@ case "$OS" in
> + esac
> + 
>   case "$UNAME" in
>  -  Darwin) MD5SUM="md5 -r" ;;
>  -  FreeBSD) MD5SUM="gmd5sum" ;;
> +-  NetBSD) MD5SUM="md5 -n" ;;

Presumably this is just adapting the patch to the upstream changes; upstream added support for NetBSD.

This patch appears to remove the specialcasing for checksumming for all platforms, presumably because we want to use the One True md5sum command that we get from the Nix environment rather than whatever the platform-specific-usually-installed-by-default one is.
