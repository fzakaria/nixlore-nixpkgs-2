From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: clarify coq override
Date: Wed, 13 Jul 2022 11:39:59 +0000
Message-ID: <181340.rc919976455@nixpkgs.nixlore.dev>
In-Reply-To: <181340.rc919964669@nixpkgs.nixlore.dev>
References: <181340@nixpkgs.nixlore.dev> <181340.rc919964669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181340#discussion_r919976455
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
> @@ -5,9 +5,11 @@
>  The Coq derivation is overridable through the `coq.override overrides`, where overrides is an attribute set which contains the arguments to override. We recommend overriding either of the following
>  
>  * `version` (optional, defaults to the latest version of Coq selected for nixpkgs, see `pkgs/top-level/coq-packages` to witness this choice), which follows the conventions explained in the `coqPackages` section below,
> -* `customOCamlPackage` (optional, defaults to `null`, which lets Coq choose a version automatically), which can be set to any of the ocaml packages attribute of `ocaml-ng` (such as `ocaml-ng.ocamlPackages_4_10` which is the default for Coq 8.11 for example).
> +* `customOCamlPackages` (optional, defaults to `null`, which lets Coq choose a version automatically), which can be set to any of the ocaml packages attribute of `ocaml-ng` (such as `ocaml-ng.ocamlPackages_4_10` which is the default for Coq 8.11 for example).
>  * `coq-version` (optional, defaults to the short version e.g. "8.10"), is a version number of the form "x.y" that indicates which Coq's version build behavior to mimic when using a source which is not a release. E.g. `coq.override { version = "d370a9d1328a4e1cdb9d02ee032f605a9d94ec7a"; coq-version = "8.10"; }`.
>  
> +The associated package set can be optained using `mkCoqPackages coq`, where `coq` is the `coq` derivation to use.

```suggestion
The associated package set can be optained using `mkCoqPackages coq`, where `coq` is the Coq derivation to use.
```

Suggestion (possibly something for the [general documentation contribution guide](https://github.com/nix-dot-dev/nix.dev/pull/261)): Use the relevant name (shell command, derivation, repository) in `monospace`. If a tool has a proper name, use that only in cases like here, where distinction is important.

Rationale: The shell command is what people *usually* interact with most; in this documentation often also refers to derivations, which are code expressions; sometimes we don't have more than a repo to refer to a tool properly, and distinguishing these special names with monospace can help with skimming. Most software has ambiguous capitalization, usually worse the less prominent it is, so use that only when necessary.
