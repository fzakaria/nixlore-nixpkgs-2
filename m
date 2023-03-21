From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Tue, 21 Mar 2023 19:08:27 +0000
Message-ID: <221861.rc1143878435@nixpkgs.nixlore.dev>
In-Reply-To: <221861.rc1143804170@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev> <221861.rc1143804170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#discussion_r1143878435
X-GitHub-Login: RaitoBezarius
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
> +, enableUnfree ? false

> it's kind of implicit, but i can see that as expected behavior

Beyond "expected" or not, it makes it impossible to **not rebuild** diffoscope if you have allowUnfree without overriding the package, which is, IMHO, very bad UX.

A user probably want the cache, otherwise you will plenty of people saying "why am I compiling this" (unfree=true) while people will say "huh no it works with me" (unfree=false).

So it is definitely surprising to my eyes.
