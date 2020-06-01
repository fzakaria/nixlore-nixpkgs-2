From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: install literate files
Date: Mon, 01 Jun 2020 12:03:31 +0000
Message-ID: <89245.rc433194772@nixpkgs.nixlore.dev>
In-Reply-To: <89245.patch.e215c3bcac09@nixpkgs.nixlore.dev>
References: <89245@nixpkgs.nixlore.dev> <89245.patch.e215c3bcac09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89245#discussion_r433194772
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -67,7 +67,17 @@ A derivation can then be written using `agdaPackages.mkDerivation`. This has sim
> [...]
>  + `libraryFile` should be the file name of the `*.agda-lib` file, defaulting to `${libraryName}.agda-lib`.
>  
> -The build phase for `agdaPackages.mkDerivation` simply runs `agda` on the `Everything.agda` file. If something else is needed to build the package (e.g. `make`) then the `buildPhase` should be overridden (or a `preBuild` or `configurePhase` can be used if there are steps that need to be done prior to checking the `Everything.agda` file). `agda` and the Agda libraries contained in `buildInputs` are made available during the build phase. The install phase simply copies all `.agda`, `.agdai` and `.agda-lib` files to the output directory. Again, this can be overridden.
> +### Build phase
> +The default build phase for `agdaPackages.mkDerivation` simply runs `agda` on the `Everything.agda` file.
> +If something else is needed to build the package (e.g. `make`) then the `buildPhase` should be overridden.
> +Additionally, a `preBuild` or `configurePhase` can be used if there are steps that need to be done prior to checking the `Everything.agda` file.
> + `agda` and the Agda libraries contained in `buildInputs` are made available during the build phase.

```suggestion
`agda` and the Agda libraries contained in `buildInputs` are made available during the build phase.
```
