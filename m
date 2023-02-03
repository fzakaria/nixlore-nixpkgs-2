From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xrootd: provide fuse support (xrootdfs) for Darwin and fix the tests
Date: Fri, 03 Feb 2023 07:28:16 +0000
Message-ID: <206969.c1415220776@nixpkgs.nixlore.dev>
In-Reply-To: <206969@nixpkgs.nixlore.dev>
References: <206969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206969#issuecomment-1415220776
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to break `nixpkgs-review` (from an unrelated PR):
> 
> ```
> $ nix-env --option system x86_64-linux -f /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
> error:
>        … while querying the derivation named 'hepmc3-3.2.5'
> 
>        … while evaluating the attribute 'out.outPath'
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs/lib/customisation.nix:215:13:
> 
>           214|             drvPath = assert condition; drv.${outputName}.drvPath;
>           215|             outPath = assert condition; drv.${outputName}.outPath;
>              |             ^
>           216|           };
> 
>        … while evaluating the attribute 'buildInputs' of the derivation 'hepmc3-3.2.5'
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:286:7:
> 
>           285|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
>           286|       name =
>              |       ^
>           287|         let
> 
>        … while evaluating the attribute 'buildInputs' of the derivation 'root-6.26.10'
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:286:7:
> 
>           285|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
>           286|       name =
>              |       ^
>           287|         let
> 
>        … while evaluating the attribute 'buildInputs' of the derivation 'xrootd-5.5.1'
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:286:7:
> 
>           285|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
>           286|       name =
>              |       ^
>           287|         let
> 
>        … while evaluating call site
> 
>        at «none»:0: (source not available)
> 
>        … while calling 'getOutput'
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs/lib/attrsets.nix:832:23:
> 
>           831|   */
>           832|   getOutput = output: pkg:
>              |                       ^
>           833|     if ! pkg ? outputSpecified || ! pkg.outputSpecified
> 
>        … while evaluating call site
> 
>        at «none»:0: (source not available)
> 
>        … while calling anonymous lambda
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:233:13:
> 
>           232|       (map (drv: drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
>           233|       (map (drv: drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs'))
>              |             ^
>           234|     ]
> 
>        … while evaluating call site
> 
>        at «none»:0: (source not available)
> 
>        … while calling anonymous lambda
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs/lib/lists.nix:117:29:
> 
>           116|   */
>           117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
>              |                             ^
>           118|
> 
>        … while evaluating call site
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs/lib/lists.nix:117:32:
> 
>           116|   */
>           117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
>              |                                ^
>           118|
> 
>        … while calling anonymous lambda
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:200:81:
> 
>           199|   checkDependencyList = checkDependencyList' [];
>           200|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
>              |                                                                                 ^
>           201|     if lib.isDerivation dep || isNull dep || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep
> 
>        … while evaluating call site
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:201:8:
> 
>           200|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
>           201|     if lib.isDerivation dep || isNull dep || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep
>              |        ^
>           202|     else if lib.isList dep then checkDependencyList' ([index] ++ positions) name dep
> 
>        … while calling 'isDerivation'
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs/lib/attrsets.nix:576:5:
> 
>           575|     # Value to check.
>           576|     value: value.type or null == "derivation";
>              |     ^
>           577|
> 
>        error: undefined variable 'hostPlatform'
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-214311/nixpkgs/pkgs/top-level/all-packages.nix:1606:10:
> 
>          1605|     fuse =
>          1606|       if hostPlatform.isDarwin then osxfuse
>              |          ^
>          1607|       else if hostPlatform.isLinux then fuse
> ```
> 
> and here:
> 
> ```
> nixpkgs-review pr 206969
> $ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/206969/head:refs/nixpkgs-review/1
> Von https://github.com/NixOS/nixpkgs
>  + 885bf6b3a46...4f424907226 refs/pull/206969/head -> refs/nixpkgs-review/1  (Aktualisierung erzwungen)
> $ git worktree add /home/wogan/.cache/nixpkgs-review/pr-206969/nixpkgs 89fae351e4a69b429182e6ffdd348202dd28522e
> Bereite Arbeitsverzeichnis vor (losgelöster HEAD 89fae351e4a)
> Aktualisiere Dateien: 100% (33563/33563), fertig.
> HEAD ist jetzt bei 89fae351e4a Merge pull request #210875 from oluceps/update-maple
> $ git merge --no-commit --no-ff 4f424907226c783b9203c5cddcd0a5276980dc79
> Bereits aktuell.
> error: undefined variable 'hostPlatform'
> 
>        at /home/wogan/.cache/nixpkgs-review/pr-206969/nixpkgs/pkgs/top-level/all-packages.nix:1606:10:
> 
>          1605|     fuse =
>          1606|       if hostPlatform.isDarwin then osxfuse
>              |          ^
>          1607|       else if hostPlatform.isLinux then fuse
> (use '--show-trace' to show detailed location information)
> nix --experimental-features nix-command --system x86_64-linux eval --json --impure --no-allow-import-from-derivation --expr (import /nix/store/gn0vlbi471779yizjkvlz87xk71haq0h-nixpkgs-review-2.8.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmpvjqi88bh; }) failed to run, /tmp/tmpvjqi88bh was stored inspection
> https://github.com/NixOS/nixpkgs/pull/206969 failed to build
> ```

Oh, sorry! I've reverted this, and I'll redo the PR afterwards.
