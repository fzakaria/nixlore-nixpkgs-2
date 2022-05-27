From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression on xfce due to alias cleanup
Date: Fri, 27 May 2022 07:53:26 +0000
Message-ID: <174880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174880
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to rebuild my system with current master (6e514cffb59684ec3170c590830249f3a5e1f503) fails with the error: 
`error: xfce.dconf has been removed, use dconf instead"

This stems from PR #174277 from @romildo 

Obviously I don't use `xfce.dconf` anywhere in my config. Running my deployment with `--show-trace` yields:
```
error: xfce.dconf has been removed, use dconf instead

       … while evaluating 'isDerivation'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/attrsets.nix:427:18:

          426|   */
          427|   isDerivation = x: x.type or null == "derivation";
             |                  ^
          428|

       … from call site

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/pkgs/stdenv/generic/make-derivation.nix:201:8:

          200|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
          201|     if lib.isDerivation dep || isNull dep || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep
             |        ^
          202|     else if lib.isList dep then checkDependencyList' ([index] ++ positions) name dep

       … while evaluating anonymous lambda

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/pkgs/stdenv/generic/make-derivation.nix:200:81:

          199|   checkDependencyList = checkDependencyList' [];
          200|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
             |                                                                                 ^
          201|     if lib.isDerivation dep || isNull dep || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep

       … from call site

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/lists.nix:117:32:

          116|   */
          117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          118|

       … while evaluating anonymous lambda

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/lists.nix:117:29:

          116|   */
          117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          118|

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/pkgs/stdenv/generic/make-derivation.nix:229:13:

          228|       (map (drv: drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          229|       (map (drv: drv.crossDrv or drv) (checkDependencyList "buildInputs" buildInputs))
             |             ^
          230|     ]

       … from call site

       … while evaluating 'getOutput'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/attrsets.nix:598:23:

          597|   */
          598|   getOutput = output: pkg:
             |                       ^
          599|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … from call site

       … while evaluating the attribute 'buildInputs' of the derivation 'catfish-4.16.3'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while evaluating the attribute 'out.outPath'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/customisation.nix:204:13:

          203|             drvPath = assert condition; drv.${outputName}.drvPath;
          204|             outPath = assert condition; drv.${outputName}.outPath;
             |             ^
          205|           };

       … while evaluating the attribute 'passAsFile'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/pkgs/build-support/buildenv/default.nix:77:5:

           76|     # XXX: The size is somewhat arbitrary
           77|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |     ^
           78|   }

       … while evaluating the attribute 'passAsFile' of the derivation 'home-manager-path'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while evaluating the attribute 'value'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/modules.nix:581:44:

          580|       defnsByName' = byName "config" (module: value:
          581|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          582|         ) configs;

       … while evaluating 'dischargeProperties'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/modules.nix:832:25:

          831|   */
          832|   dischargeProperties = def:
             |                         ^
          833|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/modules.nix:761:137:

          760|         defs' = concatMap (m:
          761|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          762|         ) defs;

       … while evaluating definitions from `/nix/store/3ryjqqkk8vfbxl1c3m1a2vwf01ivfcyx-source/modules/home-environment.nix':

       … while evaluating anonymous lambda

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/modules.nix:760:28:

          759|         # Process mkMerge and mkIf properties.
          760|         defs' = concatMap (m:
             |                            ^
          761|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/modules.nix:760:17:

          759|         # Process mkMerge and mkIf properties.
          760|         defs' = concatMap (m:
             |                 ^
          761|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/modules.nix:873:7:

          872|     in {
          873|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          874|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/modules.nix:774:9:

          773|       in {
          774|         values = defs''';
             |         ^
          775|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'mergedValue'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/modules.nix:780:5:

          779|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          780|     mergedValue =
             |     ^
          781|       if isDefined then

       … while evaluating the option `home.activation.installPackages.data':

       … while evaluating the attribute 'value'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/modules.nix:746:9:

          745|     in warnDeprecation opt //
          746|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          747|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/modules.nix:296:72:

          295|           # For definitions that have an associated option
          296|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          297|

       … from call site

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/attrsets.nix:401:20:

          400|               then recurse (path ++ [name]) value
          401|               else f (path ++ [name]) value;
             |                    ^
          402|         in mapAttrs g;

       … while evaluating 'g'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/lib/attrsets.nix:398:19:

          397|           g =
          398|             name: value:
             |                   ^
          399|             if isAttrs value && cond value

       … from call site

       … while evaluating the attribute 'data'

       at /nix/store/3ryjqqkk8vfbxl1c3m1a2vwf01ivfcyx-source/modules/lib/dag.nix:84:9:

           83|         name = n;
           84|         data = v.data;
             |         ^
           85|         after = v.after ++ dagBefore dag n;

       … while evaluating the attribute 'data'

       at /nix/store/3ryjqqkk8vfbxl1c3m1a2vwf01ivfcyx-source/modules/lib/dag.nix:90:37:

           89|     in if sorted ? result then {
           90|       result = map (v: { inherit (v) name data; }) sorted.result;
             |                                     ^
           91|     } else

       … while evaluating 'mkCmd'

       at /nix/store/3ryjqqkk8vfbxl1c3m1a2vwf01ivfcyx-source/modules/home-environment.nix:638:17:

          637|       let
          638|         mkCmd = res: ''
             |                 ^
          639|             _iNote "Activating %s" "${res.name}"

       … from call site

       … while evaluating the attribute 'text' of the derivation 'activation-script'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while evaluating the attribute 'buildCommand' of the derivation 'home-manager-generation'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while evaluating the attribute 'passAsFile'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/pkgs/build-support/buildenv/default.nix:77:5:

           76|     # XXX: The size is somewhat arbitrary
           77|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |     ^
           78|   }

       … while evaluating the attribute 'passAsFile' of the derivation 'activatable-home-manager-generation'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while evaluating anonymous lambda

       at /nix/store/5i8qckhjn7kjs1a1kqk2dfnlymqjf8dp-source/flake.nix:113:64:

          112|               final.runCommandNoCC "deploy-rs-check-activate" { } ''
          113|                 for x in ${builtins.concatStringsSep " " (map (p: builtins.concatStringsSep ":" p) profiles)}; do
             |                                                                ^
          114|                   profile_path=$(echo $x | cut -f1 -d:)

       … from call site

       … while evaluating the attribute 'buildCommand' of the derivation 'deploy-rs-check-activate'

       at /nix/store/9s4lv6q4zmlw9w4rqfrl11fw36k96aqd-source/pkgs/stdenv/generic/make-derivation.nix:278:7:

          277|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          278|       name =
             |       ^
          279|         let

       … while checking the derivation 'checks.x86_64-linux.activate'

       … while checking flake output 'checks'

       at /nix/store/7mw7im4nfpzvf6b47wx0yvl6xp42mqcm-source/flake.nix:487:7:

          486|       # some packages not beeing able to compile for it (like brave or zoom)
          487|       checks =
             |       ^
          488|         if (system != "aarch64-linux") then
```
Looking at the source of `catfish` just shows the correct usage of `dconf`as far as I can tell. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. checkout nixpkgs locally to the given commit
2. nixos-rebuild with local nixpkgs

### Expected behavior
Rebuild without issues.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@NixOS/xfce 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.41, NixOS, 22.05 (Quokka), 22.05.20220520.7b7cad0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174880
