From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Tue, 23 May 2023 15:11:05 +0000
Message-ID: <233628.c1559639096@nixpkgs.nixlore.dev>
In-Reply-To: <233628@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#issuecomment-1559639096
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to evaluate on my machine:
```
error:
       … while evaluating call site

       at /home/raito/.cache/nixpkgs-review/pr-233628-1/nixpkgs/pkgs/top-level/all-packages.nix:16304:20:

        16303|
        16304|   buildRustCrate = callPackage ../build-support/rust/build-rust-crate { };
             |                    ^
        16305|   buildRustCrateHelpers = callPackage ../build-support/rust/build-rust-crate/helpers.nix { };

       … while calling 'callPackageWith'

       at /home/raito/.cache/nixpkgs-review/pr-233628-1/nixpkgs/lib/customisation.nix:128:35:

          127|   */
          128|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          129|     let

       … while evaluating call site

       at /home/raito/.cache/nixpkgs-review/pr-233628-1/nixpkgs/lib/customisation.nix:141:10:

          140|         # Filter out arguments that have a default value
          141|         (lib.filterAttrs (name: value: ! value)
             |          ^
          142|         # Filter out arguments that would be passed

       … while calling 'filterAttrs'

       at /home/raito/.cache/nixpkgs-review/pr-233628-1/nixpkgs/lib/attrsets.nix:305:5:

          304|     # The attribute set to filter
          305|     set:
             |     ^
          306|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));

       … while evaluating call site

       at /home/raito/.cache/nixpkgs-review/pr-233628-1/nixpkgs/lib/customisation.nix:131:15:

          130|       f = if lib.isFunction fn then fn else import fn;
          131|       fargs = lib.functionArgs f;
             |               ^
          132|

       … while calling 'functionArgs'

       at /home/raito/.cache/nixpkgs-review/pr-233628-1/nixpkgs/lib/trivial.nix:440:18:

          439|   */
          440|   functionArgs = f:
             |                  ^
          441|     if f ? __functor

       error: undefined variable 'rust'

       at /home/raito/.cache/nixpkgs-review/pr-233628-1/nixpkgs/pkgs/build-support/rust/build-rust-crate/default.nix:72:50:

           71|
           72|   configureCrate = import ./configure-crate.nix {
             |                                                  ^
           73|     inherit lib stdenv rust echo_colored noisily mkRustcDepArgs mkRustcFeatureArgs;
https://github.com/NixOS/nixpkgs/pull/233628 failed to build
```

with `nixpkgs-review`
