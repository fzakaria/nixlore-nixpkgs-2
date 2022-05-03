From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Tue, 03 May 2022 09:45:56 +0000
Message-ID: <161977.rc863621519@nixpkgs.nixlore.dev>
In-Reply-To: <161977.patch.61cf90afc6f7@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev> <161977.patch.61cf90afc6f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#discussion_r863621519
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
> @@ -29,14 +29,19 @@ The recommended way of defining a derivation for a Coq library, is to use the `c
> [...]
> +* `nativeBuildInputs` (optional), is a list of programs and libraries that are required to build the current derivation, in addition to the default ones (namely `which`, `dune` and `ocaml` depending on whether `useDune2`, `useDune2ifVersion` and `mlPlugin` are set).
> +* `extraNativeBuildInputs` (optional, deprecated), an additional list of derivation to add to `nativeBuildInputs`,
> +* `overrideNativeBuildInputs` (optional) replaces the default list of derivation to which `nativeBuildInputs` and `extraNativeBuildInputs` adds extra elements,
> +* `buildInputs` (optional), is a list of programs and libraries that are required to build and run the current derivation, in addition to the default one `[ coq ]`,
> +* `extraBuildInputs` (optional, deprecated), an additional list of derivation to add to `buildInputs`,
> +* `overrideBuildInputs` (optional) replaces the default list of derivation to which `buildInputs` and `extraBuildInput` adds extras elements,
> +* `propagatedBuildInputs` (optional) is passed as is to `mkDerivation`, we recommend to use this for Coq libraries and Coq plugin dependencies, as this makes sure the paths of the compiled libraries and plugins will always be added to the build environemnets of subsequent derivation, which is necessary for Coq packages to work correctly,
>  * `mlPlugin` (optional, defaults to `false`). Some extensions (plugins) might require OCaml and sometimes other OCaml packages. Standard dependencies can be added by setting the current option to `true`. For a finer grain control, the `coq.ocamlPackages` attribute can be used in `extraBuildInputs` to depend on the same package set Coq was built against.

In `extraBuildInputs` or in `buildInputs` + `propagatedBuildInputs`?
