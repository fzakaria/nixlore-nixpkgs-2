From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] texlive: multi-output packages (subset of #250805)
Date: Sun, 08 Oct 2023 18:40:34 +0000
Message-ID: <250963.rc1349759281@nixpkgs.nixlore.dev>
In-Reply-To: <250963.rc1307739006@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev> <250963.rc1307739006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963#discussion_r1349759281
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

For clarity: I removed `makeOverridable` because the interface of `buildTeXLivePackage` is still unstable, so I am marking this as resolved. It will need to be addressed, but presumably after 23.11.
