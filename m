From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: enable debuginfod support
Date: Wed, 29 Mar 2023 18:49:11 +0000
Message-ID: <223240.rc1152355707@nixpkgs.nixlore.dev>
In-Reply-To: <223240.patch.b7bad825f747@nixpkgs.nixlore.dev>
References: <223240@nixpkgs.nixlore.dev> <223240.patch.b7bad825f747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223240#discussion_r1152355707
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -77,15 +77,43 @@ stdenv.mkDerivation rec {
> [...]
> +      mv -v $i $libdebuginfod/lib/
> +    done
> +
> +    # fix the executables depending on it
> +    for i in $bin/bin/debuginfod*; do
> +      origRpath="$(patchelf --print-rpath "$i")"
> +      patchelf --set-rpath "$libdebuginfod/lib:$origRpath" "$i"
> +    done

The need for `patchelf` to keep the package running always irks me: it always has a potential missing some reference to patch. Why not keep it in `$lib` instead? `elfutils` is a toolchain-style package I would say. It's OK to have a few extra dependencies. Looking at the individual deps you mention:

- `libarchive` seems to pull in extra 2MB: 800K of libarchive itself and 1.2MB of libxml2 (the rest looks like baseline packages)
- `libcurl` seems to pull in extra 5.2MB: curl itself (800KB), libktb5 (2.2MB), brotli (1.7MB) (the rest looks like baseline packages)

I would say these are benign and worth pulling in unconditionally. The `curl` one is especially weak I would say as `curl` is already present in a typical system.

WDYT of just installing `debuginfod` by default?
