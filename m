From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Fri, 07 Apr 2023 00:18:58 +0000
Message-ID: <178717.rc1160348925@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1160293217@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1160293217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1160348925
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

Nothing a little `sed` can't do 😅 I'm more concerned about having numbers on whether doing ~~any of this~~ any further experimenting (otherwise I think this PR is ready to go) is worth the effort at all. I thought about it for a moment and realized that benchmarking can be quite a bit of a job: there's nix evaluation cache, there's garbage collection...
