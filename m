From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sat, 16 Mar 2024 19:41:56 +0000
Message-ID: <178717.rc1527235429@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1527165574@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1527165574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1527235429
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -625,18 +625,24 @@ rec {
> [...]
> +  writeReferenceClosureToFile = paths: runCommand "runtime-deps"
>      {
> -      exportReferencesGraph = [ "graph" path ];
> +      __structuredAttrs = true; # Get the cleaner exportReferencesGraph interface
> +      exportReferencesGraph.graph =
> +        lib.sort lib.lessThan (
> +          map (p: "${p}") (
> +            lib.filter (p: p != null && p != "") paths));

Alright, maintainability matters. Let's embrace a flatter stream-processing expression.
