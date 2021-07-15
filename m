From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Thu, 15 Jul 2021 15:17:01 +0000
Message-ID: <116690.rc670559881@nixpkgs.nixlore.dev>
In-Reply-To: <116690.patch.08e1d7ba076a@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev> <116690.patch.08e1d7ba076a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#discussion_r670559881
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
> @@ -41,10 +45,18 @@ The recommended way of defining a derivation for a Coq library, is to use the `c
> [...]
>  
> +The builder `mkCoqDerivation` can also by applied to a function taking an attribute set and returning one. The main reason for using this feature is to get the version number as computed by `mkCoqDerivation`, as in:
> +```
> +cat $(nix-build -E 'with import ./. {}; coqPackages.mkCoqDerivation (computed: {
> +  pname = "test"; src = mktemp; defaultVersion = "1.0";
> +  VERSION = computed.version; installPhase = "echo $VERSION > $out";})')
> +```
> +will return `999`. This does a fixpoint computation, so do not use an attribute of `computed` in order to alter the outcome of the same attribute or you will get an infinite recursion.  For a concrete example see `coqPackage.mathcomp-analysis`.

The `mathcomp-analysis` example is way more interesting *and* understandable that this one. So I would suggest quoting it directly in the doc here (but skipping the parts that are not relevant to illustrate the behavior).
