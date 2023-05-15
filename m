From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] backgroundremover: init at 0.2.1
Date: Mon, 15 May 2023 00:08:52 +0000
Message-ID: <231950.c1547038830@nixpkgs.nixlore.dev>
In-Reply-To: <231950@nixpkgs.nixlore.dev>
References: <231950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231950#issuecomment-1547038830
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agh! In migrating changes over I've stuffed up slightly. The python-modules folder has incorrectly been placed in an incorrect scope facepalm
> 
> Changes incoming...

Yeah, bruh

```
error:
       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'func'

       at /home/lucasew/.cache/nixpkgs-review/pr-231950/nixpkgs/pkgs/development/interpreters/python/default.nix:40:24:

           39|           valid = value: pythonPackages.hasPythonModule value || providesSetupHook value || lib.elem value exceptions;
           40|           func = name: value:
             |                        ^
           41|             if lib.isDerivation value then

       … while evaluating call site

       at /home/lucasew/.cache/nixpkgs-review/pr-231950/nixpkgs/pkgs/development/interpreters/python/default.nix:41:16:

           40|           func = name: value:
           41|             if lib.isDerivation value then
             |                ^
           42|               lib.extendDerivation (valid value || throw "${name} should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.") {} value

       … while calling 'isDerivation'

       at /home/lucasew/.cache/nixpkgs-review/pr-231950/nixpkgs/lib/attrsets.nix:636:5:

          635|     # Value to check.
          636|     value: value.type or null == "derivation";
             |     ^
          637|

       … while evaluating call site

       at /home/lucasew/.cache/nixpkgs-review/pr-231950/nixpkgs/pkgs/top-level/python-packages.nix:1146:23:

         1145|
         1146|   backgroundremover = callPackage ../development/python-modules/backgroundremover { };
             |                       ^
         1147|

       … while calling 'callPackageWith'

       at /home/lucasew/.cache/nixpkgs-review/pr-231950/nixpkgs/lib/customisation.nix:128:35:

          127|   */
          128|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          129|     let

       … while evaluating call site

       at /home/lucasew/.cache/nixpkgs-review/pr-231950/nixpkgs/lib/customisation.nix:141:10:

          140|         # Filter out arguments that have a default value
          141|         (lib.filterAttrs (name: value: ! value)
             |          ^
          142|         # Filter out arguments that would be passed

       … while calling 'filterAttrs'

       at /home/lucasew/.cache/nixpkgs-review/pr-231950/nixpkgs/lib/attrsets.nix:305:5:

          304|     # The attribute set to filter
          305|     set:
             |     ^
          306|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));

       … while evaluating call site

       at /home/lucasew/.cache/nixpkgs-review/pr-231950/nixpkgs/lib/customisation.nix:131:15:

          130|       f = if lib.isFunction fn then fn else import fn;
          131|       fargs = lib.functionArgs f;
             |               ^
          132|

       … while calling 'functionArgs'

       at /home/lucasew/.cache/nixpkgs-review/pr-231950/nixpkgs/lib/trivial.nix:440:18:

          439|   */
          440|   functionArgs = f:
             |                  ^
          441|     if f ? __functor

       error: getting status of '/home/lucasew/.cache/nixpkgs-review/pr-231950/nixpkgs/pkgs/development/python-modules/backgroundremover': No such file or directory
https://github.com/NixOS/nixpkgs/pull/231950 failed to build
$ git worktree prune
```
