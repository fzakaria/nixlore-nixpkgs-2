From: "hoidOS" <hoidOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: error: value is null while a Boolean was expected
Date: Tue, 30 May 2023 06:48:49 +0000
Message-ID: <234948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234948
X-GitHub-Login: hoidOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1.  … while evaluating the attribute 'buildCommand' of the derivation 'home-manager-generation'
2. Error happens on the nixos-unstable channel
3. Pinned the nixpkgs to commit 6b554aae1cf48cb39d4a61a51f826859027a93e2 and the error is gone.

### Build log

```
error:
       … while evaluating the attribute 'buildCommand' of the derivation 'home-manager-generation'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/stdenv/generic/make-derivation.nix:303:7:

          302|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          303|       name =
             |       ^
          304|         let

       … while evaluating the attribute 'text' of the derivation 'activation-script'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/stdenv/generic/make-derivation.nix:303:7:

          302|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          303|       name =
             |       ^
          304|         let

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'mkCmd'

       at /nix/store/i13s9jbv6fcwd4zfqsqbndnxwwiyxq6a-source/modules/home-environment.nix:659:17:

          658|       let
          659|         mkCmd = res: ''
             |                 ^
          660|             _iNote "Activating %s" "${res.name}"

       … while evaluating the attribute 'data'

       at /nix/store/i13s9jbv6fcwd4zfqsqbndnxwwiyxq6a-source/modules/lib/dag.nix:89:37:

           88|     in if sorted ? result then {
           89|       result = map (v: { inherit (v) name data; }) sorted.result;
             |                                     ^
           90|     } else

       … while evaluating the attribute 'data'

       at /nix/store/i13s9jbv6fcwd4zfqsqbndnxwwiyxq6a-source/modules/lib/dag.nix:83:9:

           82|         name = n;
           83|         data = v.data;
             |         ^
           84|         after = v.after ++ dagBefore dag n;

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the attribute 'value'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:759:9:

          758|     in warnDeprecation opt //
          759|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          760|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home.activation.checkFilesChanged.data':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:794:5:

          793|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          794|     mergedValue =
             |     ^
          795|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:788:9:

          787|       in {
          788|         values = defs''';
             |         ^
          789|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:887:7:

          886|     in {
          887|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          888|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:774:17:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                 ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:774:28:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                            ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/i13s9jbv6fcwd4zfqsqbndnxwwiyxq6a-source/modules/files.nix':

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:775:137:

          774|         defs' = concatMap (m:
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          776|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … while evaluating the attribute 'value'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:599:44:

          598|       defnsByName' = byName "config" (module: value:
          599|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          600|         ) configs;

       … while evaluating call site

       at /nix/store/i13s9jbv6fcwd4zfqsqbndnxwwiyxq6a-source/modules/files.nix:299:12:

          298|         declare -A changedFiles
          299|       '' + concatMapStrings (v:
             |            ^
          300|         let

       … while calling 'concatMapStrings'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/strings.nix:59:25:

           58|   */
           59|   concatMapStrings = f: list: concatStrings (map f list);
             |                         ^
           60|

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /nix/store/i13s9jbv6fcwd4zfqsqbndnxwwiyxq6a-source/modules/files.nix:299:30:

          298|         declare -A changedFiles
          299|       '' + concatMapStrings (v:
             |                              ^
          300|         let

       … while evaluating call site

       at /nix/store/i13s9jbv6fcwd4zfqsqbndnxwwiyxq6a-source/modules/files.nix:301:23:

          300|         let
          301|           sourceArg = escapeShellArg (sourceStorePath v);
             |                       ^
          302|           targetArg = escapeShellArg v.target;

       … while calling 'escapeShellArg'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/strings.nix:427:20:

          426|   */
          427|   escapeShellArg = arg: "'${replaceStrings ["'"] ["'\\''"] (toString arg)}'";
             |                    ^
          428|

       … while evaluating call site

       at /nix/store/i13s9jbv6fcwd4zfqsqbndnxwwiyxq6a-source/modules/files.nix:301:39:

          300|         let
          301|           sourceArg = escapeShellArg (sourceStorePath v);
             |                                       ^
          302|           targetArg = escapeShellArg v.target;

       … while calling 'sourceStorePath'

       at /nix/store/i13s9jbv6fcwd4zfqsqbndnxwwiyxq6a-source/modules/files.nix:15:21:

           14|
           15|   sourceStorePath = file:
             |                     ^
           16|     let

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the attribute 'value'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:759:9:

          758|     in warnDeprecation opt //
          759|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          760|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home.file."/home/kraftc/.config/kitty/kitty.conf".source':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:794:5:

          793|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          794|     mergedValue =
             |     ^
          795|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:788:9:

          787|       in {
          788|         values = defs''';
             |         ^
          789|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:887:7:

          886|     in {
          887|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          888|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:774:17:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                 ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:774:28:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                            ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/i13s9jbv6fcwd4zfqsqbndnxwwiyxq6a-source/modules/misc/xdg.nix':

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:775:137:

          774|         defs' = concatMap (m:
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          776|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … while evaluating the attribute 'value'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:599:44:

          598|       defnsByName' = byName "config" (module: value:
          599|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          600|         ) configs;

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the attribute 'value'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:759:9:

          758|     in warnDeprecation opt //
          759|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          760|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `xdg.configFile."kitty/kitty.conf".source':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:794:5:

          793|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          794|     mergedValue =
             |     ^
          795|       if isDefined then

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:796:12:

          795|       if isDefined then
          796|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |            ^
          797|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling anonymous lambda

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:796:17:

          795|       if isDefined then
          796|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                 ^
          797|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/modules.nix:796:22:

          795|       if isDefined then
          796|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                      ^
          797|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling 'check'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/types.nix:490:15:

          489|       descriptionClass = "noun";
          490|       check = x: isStringLike x && builtins.substring 0 1 (toString x) == "/";
             |               ^
          491|       merge = mergeEqualOption;

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/stdenv/generic/make-derivation.nix:506:14:

          505|   meta = checkMeta.commonMeta { inherit validity attrs pos references; };
          506|   validity = checkMeta.assertValidity { inherit meta attrs; };
             |              ^
          507|

       … while calling 'assertValidity'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/stdenv/generic/check-meta.nix:442:20:

          441|
          442|   assertValidity = { meta, attrs }: let
             |                    ^
          443|       validity = checkValidity attrs;

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/stdenv/generic/check-meta.nix:443:18:

          442|   assertValidity = { meta, attrs }: let
          443|       validity = checkValidity attrs;
             |                  ^
          444|     in validity // {

       … while calling 'checkValidity'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/stdenv/generic/check-meta.nix:343:19:

          342|   # Along with a boolean flag for each reason
          343|   checkValidity = attrs:
             |                   ^
          344|     # Check meta attribute types first, to make sure it is always called even when there are other issues

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/stdenv/generic/check-meta.nix:362:13:

          361|     # --- Put checks that can be ignored here ---
          362|     else if hasDeniedUnfreeLicense attrs && !(hasAllowlistedLicense attrs) then
             |             ^
          363|       { valid = "no"; reason = "unfree"; errormsg = "has an unfree license (‘${showLicense attrs.meta.license}’)"; }

       … while calling 'hasDeniedUnfreeLicense'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/stdenv/generic/check-meta.nix:77:28:

           76|   # `allowUnfreePredicate` function.
           77|   hasDeniedUnfreeLicense = attrs:
             |                            ^
           78|     hasUnfreeLicense attrs &&

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/stdenv/generic/check-meta.nix:78:5:

           77|   hasDeniedUnfreeLicense = attrs:
           78|     hasUnfreeLicense attrs &&
             |     ^
           79|     !allowUnfree &&

       … while calling 'hasUnfreeLicense'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/stdenv/generic/check-meta.nix:51:22:

           50|
           51|   hasUnfreeLicense = attrs:
             |                      ^
           52|     hasLicense attrs &&

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/stdenv/generic/check-meta.nix:52:5:

           51|   hasUnfreeLicense = attrs:
           52|     hasLicense attrs &&
             |     ^
           53|     isUnfree (lib.lists.toList attrs.meta.license);

       … while calling 'hasLicense'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/stdenv/generic/check-meta.nix:34:16:

           33|
           34|   hasLicense = attrs:
             |                ^
           35|     attrs ? meta.license;

       … while evaluating call site

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/build-support/trivial-builders/default.nix:144:16:

          143|         passAsFile = [ "text" ];
          144|         meta = lib.optionalAttrs (executable && matches != null) {
             |                ^
          145|           mainProgram = lib.head matches;

       … while calling 'optionalAttrs'

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/lib/attrsets.nix:675:5:

          674|     # The attribute set to return if `cond` is `true`.
          675|     as:
             |     ^
          676|     if cond then as else {};

       error: value is null while a Boolean was expected

       at /nix/store/ry6yyi3v01cpjak7spmmjrbk6hmd4zcq-source/pkgs/build-support/trivial-builders/default.nix:144:35:

          143|         passAsFile = [ "text" ];
          144|         meta = lib.optionalAttrs (executable && matches != null) {
             |                                   ^
          145|           mainProgram = lib.head matches;
```

### Additional context

Error happens on the nixos-unstable channel while rebuilding home-manager. I checked all the inputs and it's comming from one of the commits after 6b554aae1cf48cb39d4a61a51f826859027a93e2

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.30, NixOS, 23.05 (Stoat), 23.05.20230529.0f7f5ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234948
