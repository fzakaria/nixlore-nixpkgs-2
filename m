From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Fri, 07 Apr 2023 21:29:41 +0000
Message-ID: <178717.rc1160976414@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1160293217@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1160293217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1160976414
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -761,6 +761,36 @@ rec {
> [...]
>  
> +  /**
> +   * Write the references (i.e. the runtime dependencies in the Nix store) of the elements in `paths' to a file.
> +   * The elements are sorted according to their hashes, and duplicated lines are removed.
> +   */
> +  writeMultipleReferencesToFile = paths: runCommand "runtime-deps-multiple" {
> +    # Uniquely sort the input paths to reduce unnessesary rebuilds
> +    referencesFiles = map writeReferencesToFile (lib.pipe (map toString paths) [ (builtins.sort builtins.lessThan) lib.unique ]);

My workflow to benchmark the build of a package:

Suppose the package to be benchmarked is `hello`, a non-fixed-output derivation in Nixpkgs:

1.  Preparation
    ```sh
    # Reduce the possibility for the target package to appear in the store.
    # should we already have it in the store, the benchmark won't work.
    nix-store --gc
    cd path/to/nixpkgs
    # Get all the dependencies ready.
    nix-shell -A hello --run exit
    ```

2.  Actual build. Add timing code around this commnd:
    ```
    nix-build --offline --no-out-link -A hello
    ```
