From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Thu, 06 Apr 2023 22:03:41 +0000
Message-ID: <178717.rc1160293217@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1160293217
X-GitHub-Login: SomeoneSerge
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

Ok, so now I'm looking at https://github.com/NixOS/nixpkgs/pull/224636/files#diff-35d95fd2d33596cbcc6f411406cd7a1a847e1d86e206c7aa248732f2254b52d0R38 and I'm beginning to understand what this is meant to be used for. From what I understand, each evaluation of `writeReferencesToFile` amounts to a single `runCommand`.

Question: why should `map writeReferencesToFile (lib.pipe (map toString paths) [ (builtins.sort builtins.lessThan) lib.unique ])` ($N$ lighter runCommands) be faster than one bigger runCommand:

```nix
let
  directDeps = (lib.pipe (map toString paths) [ (builtins.sort builtins.lessThan) lib.unique ]);
  directDepsTxt = writeText "direct-deps.txt" (concatStringsSep "\n" uniqueDirectDependencies;
in writeReferencesToFile directDepsTxt;
```
