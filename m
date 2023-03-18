From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Sat, 18 Mar 2023 19:17:19 +0000
Message-ID: <221861.rc1141108401@nixpkgs.nixlore.dev>
In-Reply-To: <221861.patch.43957dc1501d@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev> <221861.patch.43957dc1501d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#discussion_r1141108401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -3,7 +3,8 @@
>  , e2fsprogs, enjarify, file, findutils, fontforge-fonttools, ffmpeg, fpc, gettext, ghc, ghostscriptX, giflib, gnumeric, gnupg, gnutar
>  , gzip, html2text, hdf5, imagemagick, jdk, libarchive, libcaca, llvm, lz4, mono, ocaml, oggvideotools, openssh, openssl, pdftk, pgpdump, poppler_utils, procyon, qemu, R
>  , radare2, sng, sqlite, squashfsTools, tcpdump, ubootTools, odt2txt, unzip, wabt, xmlbeans, xxd, xz, zip, zstd
> -, enableBloat ? false
> +, enableBloat ? !stdenv.isDarwin

```suggestion
, enableBloat ? true
```
if minimal sets this to false, it is less confusing if we default this to true.

Also I don't think it makes sense to always get the diffoscopeMinimal on darwin and on linux you get the full one with diffoscope. That's almost always unexpected. If packages don't work on darwin then they should be rather moved to linux only like it is already done for some.
