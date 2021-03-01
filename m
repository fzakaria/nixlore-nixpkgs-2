From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Mon, 01 Mar 2021 14:42:28 +0000
Message-ID: <110491.rc584765079@nixpkgs.nixlore.dev>
In-Reply-To: <110491.patch.4e8641a41505@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.patch.4e8641a41505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r584765079
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -65,12 +124,67 @@ A derivation can then be written using `agdaPackages.mkDerivation`. This has sim
> [...]
> +
>  ### Building Agda packages
>  The default build phase for `agdaPackages.mkDerivation` simply runs `agda` on the `Everything.agda` file.
>  If something else is needed to build the package (e.g. `make`) then the `buildPhase` should be overridden.
>  Additionally, a `preBuild` or `configurePhase` can be used if there are steps that need to be done prior to checking the `Everything.agda` file.
>  `agda` and the Agda libraries contained in `buildInputs` are made available during the build phase.
> 
> +For example to generate an `Everything.agda` before checking you could add a `preBuild` phase

I agree that this is quite an extensive example. I would recommend:

* Make this example a library function and use it in at least one actual library that doesn't have an `Everything.agda` file. Possibly in a separate MR.
* Reduce the example to the case of assuming and using a simple makefile. One usecase of using `preBuild` is typically when someone has a library with a makefile or some other existing mechanism to create an `Everything.agda` (like the standard library does) and they just want to drop that mechanism into here.
* Alternative: Instead of a makefile you could maybe just say in words that `preBuild` can be used to create the everything file, and then link to some agdaPackages code examples where this is done.
