From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: add guile-3 support (Gentoo patch)
Date: Sun, 26 Sep 2021 19:30:44 +0000
Message-ID: <139361.rc716249879@nixpkgs.nixlore.dev>
In-Reply-To: <139361.rc716246958@nixpkgs.nixlore.dev>
References: <139361@nixpkgs.nixlore.dev> <139361.rc716246958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139361#discussion_r716249879
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
> @@ -28,6 +28,13 @@ stdenv.mkDerivation rec {
>        pname = "31_allow_overriding_AGexe_for_crossbuild";
>        sha256 = "0h9wkc9bqb509knh8mymi43hg6n6sxg2lixvjlchcx7z0j7p8xkf";
>      })
> +    # Next upstream release will contain guile-3 support. We apply non-invasive

I think https://git.savannah.gnu.org/cgit/autogen.git/commit/?id=132576313e66ee270ebb70f82afdaeacec1f2fc1 adds guile-3 support (changes 39 files). The patch is not easy to backport as is.

https://sourceforge.net/p/autogen/bugs/196/ hints at autogen-master being able to work with guile-3 as is.

Unfortunately I was not able to generate working release tarball out of master tree to check if it has working state at all. master it requires working autogen to do generate rest if it's bits (and something magic on top I could not make to work locally). Failing at that I asked for a new at https://savannah.gnu.org/support/?110504 a few months ago.
