From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sat, 08 Apr 2023 22:17:43 +0000
Message-ID: <178717.rc1161164292@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1160293217@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1160293217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1161164292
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

Just implemented like that.

It's more simple and understandable, which is more important than the speed. It's lighter than most kind of compilation and file copying, so the speed doesn't really matter IMO. Nevertheless, it is likely to be faster than the bash associative array approach.
