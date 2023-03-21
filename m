From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: move unfree dependencies behind a enableUnfree flag
Date: Tue, 21 Mar 2023 18:21:22 +0000
Message-ID: <221861.rc1143828731@nixpkgs.nixlore.dev>
In-Reply-To: <221861.rc1143804170@nixpkgs.nixlore.dev>
References: <221861@nixpkgs.nixlore.dev> <221861.rc1143804170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221861#discussion_r1143828731
X-GitHub-Login: davidak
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

>you would have to compile

yes, i thought about that

but documentation already sais:

>Note that we are not able to test or build unfree software on Hydra due to policy.

source: https://nixos.org/manual/nixpkgs/stable/#chap-packageconfig

so shouldn't surprise

>have a different package from the named one

you mean when one person with `nixpkgs.config.allowUnfree = true;` installs diffoscope, they have a different package than one person with `false`?

it's kind of implicit, but i can see that as expected behavior

it would also be different when you override it explicitly

i think this is ok for now, but it's an interesting topic for the Nixpkgs Architecture Team to create a proper interface for packages (https://github.com/nixpkgs-architecture/issues/issues/18)
