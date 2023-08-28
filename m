From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] texlive: multi-output packages (subset of #250805)
Date: Mon, 28 Aug 2023 17:57:30 +0000
Message-ID: <250963.rc1307739006@nixpkgs.nixlore.dev>
In-Reply-To: <250963.patch.333a351b288a@nixpkgs.nixlore.dev>
References: <250963@nixpkgs.nixlore.dev> <250963.patch.333a351b288a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250963#discussion_r1307739006
X-GitHub-Login: apfelkuchen6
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

We might want to replace `lib.makeOverridable` with a variant of it that automatically unlocks the fixed hashes.
 
This doesn't have to be in this PR, any time before stabilizing (and announcing) the interface will do, but I wanted ot mention it somewhere.

On that note, we probably want individual `postUnpack`/`postFixup`-thingies for each of the containers (or possibly something that takes an attrset).
