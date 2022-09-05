From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix glibc locales on cross endian
Date: Mon, 05 Sep 2022 09:35:07 +0000
Message-ID: <188381.rc962702022@nixpkgs.nixlore.dev>
In-Reply-To: <188381.rc962024368@nixpkgs.nixlore.dev>
References: <188381@nixpkgs.nixlore.dev> <188381.rc962024368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188381#discussion_r962702022
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
> @@ -19,19 +19,26 @@ callPackage ./common.nix { inherit stdenv; } {
> [...]
> -      mkdir -p $TMPDIR/"${buildPackages.glibc.out}/lib/locale"
> +  LOCALEDEF_FLAGS = [
> +    # Awful hack: `localedef' doesn't allow the path to `locale-archive'
> +    # to be overriden, but you *can* specify a prefix, i.e. it will use
> +    # <prefix>/<path-to-glibc>/lib/locale/locale-archive.  So we use
> +    # /tmp as a prefix, meaning that the locale-archive is placed in
> +    # /tmp/nix/store/...-glibc-.../lib/locale/locale-archive.
> +    "--prefix=/tmp"

So, from my debugging, I saw that the failed load check came from mmaping the locale-archive header, whose struct is defined here: https://sourceware.org/git/?p=glibc.git;a=blob;f=locale/locarchive.h;h=e76e7ce185badcb2b3def1a5b5179c8a283a93d0;hb=HEAD#l27

I'm not completely sure whether the locale generation is 32/64 bit agnostic, I'll do some testing.
