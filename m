From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prevent eval breakage in CUDA extensions
Date: Mon, 26 Sep 2022 00:57:22 +0000
Message-ID: <192958.c1257335811@nixpkgs.nixlore.dev>
In-Reply-To: <192958@nixpkgs.nixlore.dev>
References: <192958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192958#issuecomment-1257335811
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following evaluation error when attempting to run nixpkgs-review:
```
skainswo in doodoo in nixpkgs on  master [$] took 23s
❯ nixpkgs-review pr --post-result --build-args "--max-jobs 192" 192958
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/192958/head:refs/nixpkgs-review/1
remote: Enumerating objects: 18, done.
remote: Counting objects: 100% (18/18), done.
remote: Compressing objects: 100% (13/13), done.
remote: Total 18 (delta 6), reused 14 (delta 5), pack-reused 0
Unpacking objects: 100% (18/18), 56.35 KiB | 801.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   252244a9fd7..70168c4fde0  master                -> refs/nixpkgs-review/0
   54fd3e5b7f3..356a60d23d9  refs/pull/192958/head -> refs/nixpkgs-review/1
$ git worktree add /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs 70168c4fde028ec5f7876da7c662cd9a7854c267
Preparing worktree (detached HEAD 70168c4fde0)
Updating files: 100% (31952/31952), done.
HEAD is now at 70168c4fde0 crun: drop criu workaround
$ nix-env --option system x86_64-linux -f /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 356a60d23d97bc678efdbf24ddbe681c80191126
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs -qaP --xml --out-path --show-trace --meta
error: attribute 'cudnn_8_3_2' missing

       at /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs/pkgs/development/libraries/science/math/cudnn/extension.nix:30:32:

           29|     # Set the default attributes, e.g. cudnn = cudnn_8_3_1;
           30|     defaultBuild = { "cudnn" = allBuilds.${computeName cuDnnDefaultVersion}; };
             |                                ^
           31|   in allBuilds // defaultBuild;

       … while evaluating the attribute 'cudnn'

       at /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs/pkgs/development/libraries/science/math/cudnn/extension.nix:30:22:

           29|     # Set the default attributes, e.g. cudnn = cudnn_8_3_1;
           30|     defaultBuild = { "cudnn" = allBuilds.${computeName cuDnnDefaultVersion}; };
             |                      ^
           31|   in allBuilds // defaultBuild;

       … while evaluating 'isDerivation'

       at /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs/lib/attrsets.nix:427:18:

          426|   */
          427|   isDerivation = x: x.type or null == "derivation";
             |                  ^
          428|

       … from call site

       at /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:193:8:

          192|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
          193|     if lib.isDerivation dep || isNull dep || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep
             |        ^
          194|     else if lib.isList dep then checkDependencyList' ([index] ++ positions) name dep

       … while evaluating anonymous lambda

       at /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:192:81:

          191|   checkDependencyList = checkDependencyList' [];
          192|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
             |                                                                                 ^
          193|     if lib.isDerivation dep || isNull dep || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep

       … from call site

       at /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs/lib/lists.nix:117:32:

          116|   */
          117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          118|

       … while evaluating anonymous lambda

       at /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs/lib/lists.nix:117:29:

          116|   */
          117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          118|

       … from call site

       … while evaluating anonymous lambda

       at /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:221:13:

          220|       (map (drv: drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          221|       (map (drv: drv.crossDrv or drv) (checkDependencyList "buildInputs" buildInputs))
             |             ^
          222|     ]

       … from call site

       … while evaluating 'getOutput'

       at /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs/lib/attrsets.nix:598:23:

          597|   */
          598|   getOutput = output: pkg:
             |                       ^
          599|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … from call site

       … while evaluating the attribute 'buildInputs' of the derivation 'caffe-1.0'

       at /home/skainswo/.cache/nixpkgs-review/pr-192958/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:270:7:

          269|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          270|       name =
             |       ^
          271|         let

       … while querying the derivation named 'caffe-1.0'
https://github.com/NixOS/nixpkgs/pull/192958 failed to build
$ git worktree prune
```
