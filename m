From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Mon, 03 Apr 2023 13:24:01 +0000
Message-ID: <178717.rc1155959285@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1105151025@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1105151025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1155959285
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

Update: Now I know why I sorted it. Sorting further prevents unnecessary rebuilds while keeping the output unchanged.
