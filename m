From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teyjus: 2.1 -> unstable-2019-07-26
Date: Mon, 09 Jan 2023 18:51:50 +0000
Message-ID: <209920.rc1064997729@nixpkgs.nixlore.dev>
In-Reply-To: <209920.patch.3e15a7a463a3@nixpkgs.nixlore.dev>
References: <209920@nixpkgs.nixlore.dev> <209920.patch.3e15a7a463a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209920#discussion_r1064997729
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/teyjus/default.nix b/pkgs/development/compilers/teyjus/default.nix
> @@ -11,7 +11,31 @@ stdenv.mkDerivation rec {
> [...]
> +    mv source/front/ccode_stubs.mli source/front/ccode_stubs.ml
> +    rm -r source/front/caml
> +  '';
> +
> +  patches = [
> +    ./fix-lex-to-flex.patch
> +    (fetchpatch {
> +      url = "https://github.com/gentoo/gentoo/raw/6c807fa38179efb2bfe09acf1a332c7bdf7fe0c0/dev-lang/teyjus/files/teyjus-2.1-p003-Removing-deprecated-function-String.set.patch";

Maybe it's better to grab use the patches that have been merged upstream rather than fetching from Gentoo?
