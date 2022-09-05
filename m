From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix glibc locales on cross endian
Date: Mon, 05 Sep 2022 11:26:36 +0000
Message-ID: <188381.rc962799203@nixpkgs.nixlore.dev>
In-Reply-To: <188381.rc962024368@nixpkgs.nixlore.dev>
References: <188381@nixpkgs.nixlore.dev> <188381.rc962024368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188381#discussion_r962799203
X-GitHub-Login: trofi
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

Oh, your link looks better! Let's declare it done.
