From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sat, 16 Mar 2024 12:24:39 +0000
Message-ID: <178717.rc1527165574@nixpkgs.nixlore.dev>
In-Reply-To: <178717.patch.e9fd4389d2cc@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.patch.e9fd4389d2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1527165574
X-GitHub-Login: SomeoneSerge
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

1. I imagine this means that in order to _evaluate_ anything about `exportReferencesGraph.graph` (e.g. `(head exportReferencesGraph.graph).pname)`, or length, or whatever) we first have to run the _builds_ for all of the `paths`. Idk if that fundamentally changes anything.
2. Can be rewritten as a flatter expression using e.g. `lib.pipe`
```
lib.pipe paths [
  (builtins.filter (p: p != null && p != "")
  (map (p: "${p}")) # or builtins.toString?
  (lib.sort lib.lessThan)
]
```
