From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/sources: remove 2 usages of toString on a path which will be read using fileContents
Date: Sun, 06 Nov 2022 05:27:29 +0000
Message-ID: <199812.c1304722344@nixpkgs.nixlore.dev>
In-Reply-To: <199812@nixpkgs.nixlore.dev>
References: <199812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199812#issuecomment-1304722344
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the following in `nix flake check` / `nix build -f ./pkgs/top-level/release.nix tarball`

```
nixpkgs-tarball> checking eval-release.nix
nixpkgs-tarball> trace: lib.crossLists is deprecated, use lib.cartesianProductOfSets instead
nixpkgs-tarball> trace: warning: literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description.
nixpkgs-tarball> trace: warning: lib.mkFixStrictness has no effect and will be removed. It returns its argument unmodified, so you can just remove any calls.
nixpkgs-tarball> trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
nixpkgs-tarball> trace: warning: lib.readPathsFromFile is deprecated, use a list instead
nixpkgs-tarball> trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
nixpkgs-tarball> trace: lib.zip is deprecated, use lib.zipAttrsWith instead
nixpkgs-tarball> error: getting status of '/build/source/.git': No such file or directory
nixpkgs-tarball>        … while evaluating 'readCommitFromFile'
nixpkgs-tarball>        at /build/source/lib/sources.nix:177:36:
nixpkgs-tarball>           176|   commitIdFromGitRepo =
nixpkgs-tarball>           177|     let readCommitFromFile = file: path:
nixpkgs-tarball>              |                                    ^
nixpkgs-tarball>           178|         let fileName       = path + "/" + file;
nixpkgs-tarball>        … from call site
nixpkgs-tarball>        at /build/source/lib/sources.nix:169:35:
nixpkgs-tarball>           168|
nixpkgs-tarball>           169|   pathIsGitRepo = path: (tryEval (commitIdFromGitRepo path)).success;
nixpkgs-tarball>              |                                   ^
nixpkgs-tarball>           170|
nixpkgs-tarball>        … while evaluating 'pathIsGitRepo'
nixpkgs-tarball>        at /build/source/lib/sources.nix:169:19:
nixpkgs-tarball>           168|
nixpkgs-tarball>           169|   pathIsGitRepo = path: (tryEval (commitIdFromGitRepo path)).success;
nixpkgs-tarball>              |                   ^
nixpkgs-tarball>           170|
nixpkgs-tarball>        … from call site
nixpkgs-tarball>        at /build/source/lib/trivial.nix:218:11:
nixpkgs-tarball>           217|       gitRepo      = ./.. + "/.git";
nixpkgs-tarball>           218|     in if lib.pathIsGitRepo gitRepo
nixpkgs-tarball>              |           ^
nixpkgs-tarball>           219|        then lib.commitIdFromGitRepo gitRepo
nixpkgs-tarball>        … while evaluating 'revisionWithDefault'
nixpkgs-tarball>        at /build/source/lib/trivial.nix:214:5:
nixpkgs-tarball>           213|     # Default value to return if revision can not be determined
nixpkgs-tarball>           214|     default:
nixpkgs-tarball>              |     ^
nixpkgs-tarball>           215|     let
nixpkgs-tarball>        … from call site
nixpkgs-tarball>        at /build/source/doc/doc-support/lib-function-locations.nix:3:14:
nixpkgs-tarball>             2| let
nixpkgs-tarball>             3|   revision = pkgs.lib.trivial.revisionWithDefault (nixpkgs.revision or "master");
nixpkgs-tarball>              |              ^
nixpkgs-tarball>             4|
nixpkgs-tarball>        … while evaluating anonymous lambda
nixpkgs-tarball>        at /build/source/doc/doc-support/lib-function-locations.nix:62:8:
nixpkgs-tarball>            61|   xmlstrings = (nixpkgsLib.strings.concatMapStrings
nixpkgs-tarball>            62|       ({ name, value }:
nixpkgs-tarball>              |        ^
nixpkgs-tarball>            63|       ''
nixpkgs-tarball>        … from call site
nixpkgs-tarball>        … while evaluating 'concatMapStrings'
nixpkgs-tarball>        at /build/source/lib/strings.nix:54:25:
nixpkgs-tarball>            53|   */
nixpkgs-tarball>            54|   concatMapStrings = f: list: concatStrings (map f list);
nixpkgs-tarball>              |                         ^
nixpkgs-tarball>            55|
nixpkgs-tarball>        … from call site
nixpkgs-tarball>        at /build/source/doc/doc-support/lib-function-locations.nix:61:17:
nixpkgs-tarball>            60|   urlPrefix = "https://github.com/NixOS/nixpkgs/blob/${revision}";
nixpkgs-tarball>            61|   xmlstrings = (nixpkgsLib.strings.concatMapStrings
nixpkgs-tarball>              |                 ^
nixpkgs-tarball>            62|       ({ name, value }:
nixpkgs-tarball>        … while evaluating the attribute 'text' of the derivation 'locations.xml'
nixpkgs-tarball>        at /build/source/pkgs/stdenv/generic/make-derivation.nix:270:7:
nixpkgs-tarball>           269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
nixpkgs-tarball>           270|       name =
nixpkgs-tarball>              |       ^
nixpkgs-tarball>           271|         let
nixpkgs-tarball>        … while evaluating the attribute 'buildCommand' of the derivation 'doc-support'
nixpkgs-tarball>        at /build/source/pkgs/stdenv/generic/make-derivation.nix:270:7:
nixpkgs-tarball>           269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
nixpkgs-tarball>           270|       name =
nixpkgs-tarball>              |       ^
nixpkgs-tarball>           271|         let
nixpkgs-tarball>        … while evaluating the attribute 'postPatch' of the derivation 'nixpkgs-manual'
nixpkgs-tarball>        at /build/source/pkgs/stdenv/generic/make-derivation.nix:270:7:
nixpkgs-tarball>           269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
nixpkgs-tarball>           270|       name =
nixpkgs-tarball>              |       ^
nixpkgs-tarball>           271|         let
nixpkgs-tarball>        … while evaluating the attribute 'drvPath'
nixpkgs-tarball>        at /build/source/lib/customisation.nix:210:7:
nixpkgs-tarball>           209|     in commonAttrs // {
nixpkgs-tarball>           210|       drvPath = assert condition; drv.drvPath;
nixpkgs-tarball>              |       ^
nixpkgs-tarball>           211|       outPath = assert condition; drv.outPath;
nixpkgs-tarball>        … while evaluating 'recurse'
nixpkgs-tarball>        at /build/source/maintainers/scripts/eval-release.nix:13:19:
nixpkgs-tarball>            12|   # nix-instantiate recurses into nested attribute sets.
nixpkgs-tarball>            13|   recurse = path: attrs:
nixpkgs-tarball>              |                   ^
nixpkgs-tarball>            14|     if (builtins.tryEval attrs).success then
nixpkgs-tarball>        … from call site
nixpkgs-tarball>        at /build/source/maintainers/scripts/eval-release.nix:21:69:
nixpkgs-tarball>            20|       else { recurseForDerivations = true; } //
nixpkgs-tarball>            21|            mapAttrs (n: v: let path' = path ++ [n]; in trace path' (recurse path' v)) attrs
nixpkgs-tarball>              |                                                                     ^
nixpkgs-tarball>            22|     else { };
nixpkgs-tarball>        … while evaluating anonymous lambda
nixpkgs-tarball>        at /build/source/maintainers/scripts/eval-release.nix:7:76:
nixpkgs-tarball>             6| let
nixpkgs-tarball>             7|   trace = if builtins.getEnv "VERBOSE" == "1" then builtins.trace else (x: y: y);
nixpkgs-tarball>              |                                                                            ^
nixpkgs-tarball>             8|
nixpkgs-tarball>        … from call site
nixpkgs-tarball>        at /build/source/maintainers/scripts/eval-release.nix:21:56:
nixpkgs-tarball>            20|       else { recurseForDerivations = true; } //
nixpkgs-tarball>            21|            mapAttrs (n: v: let path' = path ++ [n]; in trace path' (recurse path' v)) attrs
nixpkgs-tarball>              |                                                        ^
nixpkgs-tarball>            22|     else { };
nixpkgs-tarball>        … while evaluating anonymous lambda
nixpkgs-tarball>        at /build/source/maintainers/scripts/eval-release.nix:21:25:
nixpkgs-tarball>            20|       else { recurseForDerivations = true; } //
nixpkgs-tarball>            21|            mapAttrs (n: v: let path' = path ++ [n]; in trace path' (recurse path' v)) attrs
nixpkgs-tarball>              |                         ^
nixpkgs-tarball>            22|     else { };
nixpkgs-tarball>        … from call site
nixpkgs-tarball>        … while evaluating the attribute 'manual'
nixpkgs-tarball> build times:
nixpkgs-tarball> user time for the shell             0m0.000s
nixpkgs-tarball> system time for the shell           0m0.000s
nixpkgs-tarball> user time for all child processes   0m0.000s
nixpkgs-tarball> system time for all child processes 0m0.000s
```

remember to use https://github.com/NixOS/nix/pull/6530
