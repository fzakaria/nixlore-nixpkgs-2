From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 3.1.24 -> 3.1.39, binaryen: 112 -> 113
Date: Fri, 19 May 2023 17:52:08 +0000
Message-ID: <229718.c1555030195@nixpkgs.nixlore.dev>
In-Reply-To: <229718@nixpkgs.nixlore.dev>
References: <229718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229718#issuecomment-1555030195
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review is broken for me in general with the following error, which I believe is unrelated to this PR, but `nix-build $NIXPKGS -A emscripten` does work now with current versions.
```
error:
       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'func'

       at /Users/wcohen/.cache/nixpkgs-review/pr-229718-4/nixpkgs/pkgs/development/interpreters/python/default.nix:40:24:

           39|           valid = value: pythonPackages.hasPythonModule value || providesSetupHook value || lib.elem value exceptions;
           40|           func = name: value:
             |                        ^
           41|             if lib.isDerivation value then

       … while evaluating call site

       at /Users/wcohen/.cache/nixpkgs-review/pr-229718-4/nixpkgs/pkgs/development/interpreters/python/default.nix:41:16:

           40|           func = name: value:
           41|             if lib.isDerivation value then
             |                ^
           42|               lib.extendDerivation (valid value || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.") {} value

       … while calling 'isDerivation'

       at /Users/wcohen/.cache/nixpkgs-review/pr-229718-4/nixpkgs/lib/attrsets.nix:636:5:

          635|     # Value to check.
          636|     value: value.type or null == "derivation";
             |     ^
          637|

       … while evaluating call site

       at /Users/wcohen/.cache/nixpkgs-review/pr-229718-4/nixpkgs/pkgs/top-level/python-packages.nix:6444:10:

         6443|
         6444|   mung = callPackage ../development/python-modules/mung { };
             |          ^
         6445|

       … while calling 'callPackageWith'

       at /Users/wcohen/.cache/nixpkgs-review/pr-229718-4/nixpkgs/lib/customisation.nix:128:35:

          127|   */
          128|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          129|     let

       error: evaluation aborted with the following error message: 'Function called without required argument "scikitimage" at /Users/wcohen/.cache/nixpkgs-review/pr-229718-4/nixpkgs/pkgs/development/python-modules/mung/default.nix:9, did you mean "scikit-image"?'
```
