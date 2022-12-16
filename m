From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Fri, 16 Dec 2022 19:58:25 +0000
Message-ID: <206284.rc1051110391@nixpkgs.nixlore.dev>
In-Reply-To: <206284.rc1050535903@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev> <206284.rc1050535903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#discussion_r1051110391
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -65,13 +65,12 @@ stdenv.mkDerivation rec {
>      harfbuzz
>      icu
>      fontconfig
> +    libarchive
>      libiconv
> +    poppler_utils

That depends on what you mean by "checks". The Nix build has not been running the full test suite (`make test` runs `make busted` and `make regressions`). It takes a lot of time and introduces a TON of font and other dependencies (perl packages, etc.). All the Nix build is running is a `make check` which runs a basic end to end self check to make sure we're generating PDFs. Over and above normal run time dependencies it onl uses `pdfinfo` from `poppler_utils` to verify the resulting PDF, so that's needed for the selfcheck.

The selfcheck has no font or other crazy dependencies and is all distros should probably be running. As such `bsdtar` (from `libarchine`) is not needed. That is only used for extracting font resources used for the manual and test suite.

To disable the building of the manual, use `--without-manual`. That will still allow the self check to run without needing any of the font resource tooling.
