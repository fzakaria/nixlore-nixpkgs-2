From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Tue, 14 Feb 2023 03:46:28 +0000
Message-ID: <178717.rc1105259858@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1105151025@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1105151025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1105259858
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -777,6 +777,36 @@ rec {
> [...]
>  
> +  /**
> +   * Write the references (i.e. the runtime dependencies in the Nix store) of the elements in `paths' to a file.
> +   * The elements are sorted according to their hashes, and duplicated lines are removed.
> +   */
> +  writeMultipleReferencesToFile = paths: runCommand "runtime-deps-multiple" {
> +    # Uniquely sort input paths to reduce unnessesary packages
> +    referencesFiles = map writeReferencesToFile (builtins.unique (builtins.sort paths));

The `lib.unique` here means to and prevent unnecessary rebuilds to reduce the build time. `builtins.sort` is not needed.

Besides, I think that I might accidentally pushed an older version up here. `builtins.unique` should be `lib.unique`, and `builtins.sort` takes two arguments.
