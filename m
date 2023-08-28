From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] texlive: multi-output packages (subset of #250805)
Date: Mon, 28 Aug 2023 18:08:22 +0000
Message-ID: <250963.rc1307748772@nixpkgs.nixlore.dev>
In-Reply-To: <250963.rc1307739006@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev> <250963.rc1307739006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963#discussion_r1307748772
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -15,17 +15,27 @@
> [...]
> +/* Convert an attribute set extracted from tlpdb.nix (with the deps attribute
> +  already processed) to a fake multi-output derivation with possible outputs
> +  [ "tex" "texdoc" "texsource" "tlpkg" "out" "man" "info" ]
> +*/
> +
> +# TODO stabilise a generic interface decoupled from the finer details of the
> +# translation from texlive.tlpdb to tlpdb.nix
> +lib.makeOverridable({ pname

Good points. Re fixed hashes, we have to plan it carefully: some operations are hash safe and invalidating the hash would be surprising (like changing `postFixup` or the formats).
