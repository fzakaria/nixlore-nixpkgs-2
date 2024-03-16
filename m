From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sat, 16 Mar 2024 15:52:19 +0000
Message-ID: <178717.rc1527192397@nixpkgs.nixlore.dev>
In-Reply-To: <178717.rc1527165574@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.rc1527165574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1527192397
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

> 1. I imagine this means that in order to _evaluate_ anything about `exportReferencesGraph.graph` (e.g. `(head exportReferencesGraph.graph).pname)`, or length, or whatever) we first have to run the _builds_ for all of the `paths`. Idk if that fundamentally changes anything.

These string-like stuff will get interpolated during derivation evaluation, even if I don't interpolate them manually. They are the *dependencies* of the result derivation, and will be realized before building the result derivation. That's essentially how Nix works.

> 2. Can be rewritten as a flatter expression using e.g. `lib.pipe`
>
>
>
> ```
> lib.pipe paths [
>   (builtins.filter (p: p != null && p != "")
>   (map (p: "${p}")) # or builtins.toString?
>   (lib.sort lib.lessThan)
> ]
> ```
>
>

We cannot use `toString` instead of string interpolation in this context. `toString ./.` simply evaluates to the absolute path to that source directory instead of a store path. This case is covered under `tests.trivial-builders.references`, as one of the sample attribute `tests.trivial-builders.references.samples.path` is a Nix-Language path. I made a similar mistake when working on #204462; it took me hours to debug.

As for `lib.pipe`, I like the style pretty much, but I'm not sure if other people would think of it as an unnecessary evaluation overhead or not.
