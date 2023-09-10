From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: Reload (not restart) when only .network units change
Date: Sun, 10 Sep 2023 04:33:14 +0000
Message-ID: <249643.c1712707336@nixpkgs.nixlore.dev>
In-Reply-To: <249643@nixpkgs.nixlore.dev>
References: <249643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249643#issuecomment-1712707336
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that this PR somehow started generating the following error on my config on `master`:

```
$ nix-instantiate nixos -A system
error:
       … while calling the 'head' builtin

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:820:11:

          819|         || pred here (elemAt values 1) (head values) then
          820|           head values
             |           ^
          821|         else

       … while evaluating the attribute 'value'

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:800:9:

          799|     in warnDeprecation opt //
          800|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          801|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: value is a set while a list was expected
```

`--show-trace` does not make it much better:

```
error:
       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:816:24:

          815|     let f = attrPath:
          816|       zipAttrsWith (n: values:
             |                        ^
          817|         let here = attrPath ++ [n]; in

       … while calling 'g'

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `system.build.toplevel':

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:815:28:

          814|         # Process mkMerge and mkIf properties.
          815|         defs' = concatMap (m:
             |                            ^
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/mnt/archive/big/git/nixpkgs-master/nixos/modules/system/activation/top-level.nix':

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:816:137:

          815|         defs' = concatMap (m:
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          817|         ) defs;

       … while calling 'dischargeProperties'

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:887:25:

          886|   */
          887|   dischargeProperties = def:
             |                         ^
          888|     if def._type or "" == "merge" then

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/nixos/modules/system/activation/top-level.nix:71:12:

           70|   # Replace runtime dependencies
           71|   system = foldr ({ oldDependency, newDependency }: drv:
             |            ^
           72|       pkgs.replaceDependency { inherit oldDependency newDependency drv; }

       … while calling 'foldr'

         at /mnt/archive/big/git/nixpkgs-master/lib/lists.nix:53:20:

           52|   */
           53|   foldr = op: nul: list:
             |                    ^
           54|     let

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/lists.nix:60:8:

           59|         else op (elemAt list n) (fold' (n + 1));
           60|     in fold' 0;
             |        ^
           61|

       … while calling 'fold''

         at /mnt/archive/big/git/nixpkgs-master/lib/lists.nix:56:15:

           55|       len = length list;
           56|       fold' = n:
             |               ^
           57|         if n == len

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/nixos/modules/system/activation/top-level.nix:68:10:

           67|     then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
           68|     else showWarnings config.warnings baseSystem;
             |          ^
           69|

       … while calling 'showWarnings'

         at /mnt/archive/big/git/nixpkgs-master/lib/trivial.nix:414:28:

          413|
          414|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          415|

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/trivial.nix:414:33:

          413|
          414|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          415|

       … while calling 'foldr'

         at /mnt/archive/big/git/nixpkgs-master/lib/lists.nix:53:20:

           52|   */
           53|   foldr = op: nul: list:
             |                    ^
           54|     let

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/lists.nix:60:8:

           59|         else op (elemAt list n) (fold' (n + 1));
           60|     in fold' 0;
             |        ^
           61|

       … while calling 'fold''

         at /mnt/archive/big/git/nixpkgs-master/lib/lists.nix:56:15:

           55|       len = length list;
           56|       fold' = n:
             |               ^
           57|         if n == len

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/nixos/modules/system/activation/top-level.nix:48:16:

           47|   # makes it bootable. See `activatable-system.nix`.
           48|   baseSystem = pkgs.stdenvNoCC.mkDerivation ({
             |                ^
           49|     name = "nixos-system-${config.system.name}-${config.system.nixos.label}";

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:546:3:

          545| in
          546|   fnOrAttrs:
             |   ^
          547|     if builtins.isFunction fnOrAttrs

       … while calling 'g'

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `system.systemBuilderArgs':

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:837:59:

          836|       if isDefined then
          837|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                                                           ^
          838|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling 'merge'

         at /mnt/archive/big/git/nixpkgs-master/lib/types.nix:540:20:

          539|       check = isAttrs;
          540|       merge = loc: defs:
             |                    ^
          541|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/types.nix:541:35:

          540|       merge = loc: defs:
          541|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                   ^
          542|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while calling 'filterAttrs'

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:309:5:

          308|     # The attribute set to filter
          309|     set:
             |     ^
          310|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:310:29:

          309|     set:
          310|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                             ^
          311|

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:310:62:

          309|     set:
          310|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                                                              ^
          311|

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/types.nix:541:51:

          540|       merge = loc: defs:
          541|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                   ^
          542|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/types.nix:541:86:

          540|       merge = loc: defs:
          541|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                                                      ^
          542|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:815:28:

          814|         # Process mkMerge and mkIf properties.
          815|         defs' = concatMap (m:
             |                            ^
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/mnt/archive/big/git/nixpkgs-master/nixos/modules/system/activation/activatable-system.nix':

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:816:137:

          815|         defs' = concatMap (m:
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          817|         ) defs;

       … while calling 'dischargeProperties'

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:887:25:

          886|   */
          887|   dischargeProperties = def:
             |                         ^
          888|     if def._type or "" == "merge" then

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/nixos/modules/system/activation/activation-script.nix:137:18:

          136|       apply = set: set // {
          137|         script = systemActivationScript set false;
             |                  ^
          138|       };

       … while calling 'systemActivationScript'

         at /mnt/archive/big/git/nixpkgs-master/nixos/modules/system/activation/activation-script.nix:20:33:

           19|
           20|   systemActivationScript = set: onlyDry: let
             |                                 ^
           21|     set' = mapAttrs (_: v: if isString v then (noDepEntry v) // { supportsDryActivation = false; } else v) set;

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/nixos/modules/system/activation/activation-script.nix:49:9:

           48|
           49|       ${textClosureMap id (withDrySnippets) (attrNames withDrySnippets)}
             |         ^
           50|

       … while calling 'textClosureMap'

         at /mnt/archive/big/git/nixpkgs-master/lib/strings-with-deps.nix:75:35:

           74|
           75|   textClosureMap = f: predefined: names:
             |                                   ^
           76|     concatStringsSep "\n" (map f (textClosureList predefined names));

       … while calling 'id'

         at /mnt/archive/big/git/nixpkgs-master/lib/trivial.nix:14:5:

           13|     # The value to return
           14|     x: x;
             |     ^
           15|

       … while calling 'g'

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `system.activationScripts.etc.text':

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:815:28:

          814|         # Process mkMerge and mkIf properties.
          815|         defs' = concatMap (m:
             |                            ^
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/mnt/archive/big/git/nixpkgs-master/nixos/modules/system/etc/etc-activation.nix':

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:816:137:

          815|         defs' = concatMap (m:
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          817|         ) defs;

       … while calling 'dischargeProperties'

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:887:25:

          886|   */
          887|   dischargeProperties = def:
             |                         ^
          888|     if def._type or "" == "merge" then

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:816:24:

          815|     let f = attrPath:
          816|       zipAttrsWith (n: values:
             |                        ^
          817|         let here = attrPath ++ [n]; in

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/types.nix:565:29:

          564|       merge = loc: defs:
          565|         zipAttrsWith (name: defs:
             |                             ^
          566|           let merged = mergeDefinitions (loc ++ [name]) elemType defs;

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:815:28:

          814|         # Process mkMerge and mkIf properties.
          815|         defs' = concatMap (m:
             |                            ^
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/mnt/archive/big/git/nixpkgs-master/nixos/modules/system/etc/etc.nix':

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:816:137:

          815|         defs' = concatMap (m:
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          817|         ) defs;

       … while calling 'dischargeProperties'

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:887:25:

          886|   */
          887|   dischargeProperties = def:
             |                         ^
          888|     if def._type or "" == "merge" then

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:88:39:

           87|         then value
           88|         else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                                       ^
           89|     in atDepth 0;

       … while calling 'atDepth'

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:85:17:

           84|       len = length attrPath;
           85|       atDepth = n:
             |                 ^
           86|         if n == len

       … while evaluating derivation 'etc'
         whose name attribute is located at /mnt/archive/big/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'buildCommand' of derivation 'etc'

         at /mnt/archive/big/git/nixpkgs-master/pkgs/build-support/trivial-builders/default.nix:87:14:

           86|       enableParallelBuilding = true;
           87|       inherit buildCommand name;
             |              ^
           88|       passAsFile = [ "buildCommand" ]

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/nixos/modules/system/etc/etc.nix:54:7:

           53|     mkdir -p "$out/etc"
           54|     ${concatMapStringsSep "\n" (etcEntry: escapeShellArgs [
             |       ^
           55|       "makeEtcEntry"

       … while calling 'concatMapStringsSep'

         at /mnt/archive/big/git/nixpkgs-master/lib/strings.nix:117:5:

          116|     # List of input strings
          117|     list: concatStringsSep sep (map f list);
             |     ^
          118|

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/nixos/modules/system/etc/etc.nix:54:33:

           53|     mkdir -p "$out/etc"
           54|     ${concatMapStringsSep "\n" (etcEntry: escapeShellArgs [
             |                                 ^
           55|       "makeEtcEntry"

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/nixos/modules/system/etc/etc.nix:54:43:

           53|     mkdir -p "$out/etc"
           54|     ${concatMapStringsSep "\n" (etcEntry: escapeShellArgs [
             |                                           ^
           55|       "makeEtcEntry"

       … while calling 'concatMapStringsSep'

         at /mnt/archive/big/git/nixpkgs-master/lib/strings.nix:117:5:

          116|     # List of input strings
          117|     list: concatStringsSep sep (map f list);
             |     ^
          118|

       … while calling 'escapeShellArg'

         at /mnt/archive/big/git/nixpkgs-master/lib/strings.nix:429:20:

          428|   */
          429|   escapeShellArg = arg: "'${replaceStrings ["'"] ["'\\''"] (toString arg)}'";
             |                    ^
          430|

       … while calling 'g'

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `environment.etc."systemd/system".source':

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:837:17:

          836|       if isDefined then
          837|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                 ^
          838|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:837:22:

          836|       if isDefined then
          837|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                      ^
          838|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling 'check'

         at /mnt/archive/big/git/nixpkgs-master/lib/types.nix:493:15:

          492|       descriptionClass = "noun";
          493|       check = x: isStringLike x && builtins.substring 0 1 (toString x) == "/";
             |               ^
          494|       merge = mergeEqualOption;

       … while evaluating derivation 'system-units'
         whose name attribute is located at /mnt/archive/big/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'buildCommand' of derivation 'system-units'

         at /mnt/archive/big/git/nixpkgs-master/pkgs/build-support/trivial-builders/default.nix:87:14:

           86|       enableParallelBuilding = true;
           87|       inherit buildCommand name;
             |              ^
           88|       passAsFile = [ "buildCommand" ]

       … while evaluating derivation 'unit-systemd-networkd.service'
         whose name attribute is located at /mnt/archive/big/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'text' of derivation 'unit-systemd-networkd.service'

         at /mnt/archive/big/git/nixpkgs-master/nixos/lib/systemd-lib.nix:23:25:

           22|           allowSubstitutes = false;
           23|           inherit (unit) text;
             |                         ^
           24|         }

       … while calling 'g'

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `systemd.units."systemd-networkd.service".text':

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:815:28:

          814|         # Process mkMerge and mkIf properties.
          815|         defs' = concatMap (m:
             |                            ^
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/mnt/archive/big/git/nixpkgs-master/nixos/modules/system/boot/systemd.nix':

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:816:137:

          815|         defs' = concatMap (m:
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          817|         ) defs;

       … while calling 'dischargeProperties'

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:887:25:

          886|   */
          887|   dischargeProperties = def:
             |                         ^
          888|     if def._type or "" == "merge" then

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/nixos/lib/systemd-lib.nix:371:14:

          370|     { inherit (def) aliases wantedBy requiredBy enable overrideStrategy;
          371|       text = commonUnitText def +
             |              ^
          372|         ''

       … while calling 'commonUnitText'

         at /mnt/archive/big/git/nixpkgs-master/nixos/lib/systemd-lib.nix:355:20:

          354|
          355|   commonUnitText = def: ''
             |                    ^
          356|       [Unit]

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/nixos/lib/systemd-lib.nix:357:9:

          356|       [Unit]
          357|       ${attrsToSection def.unitConfig}
             |         ^
          358|     '';

       … while calling 'attrsToSection'

         at /mnt/archive/big/git/nixpkgs-master/nixos/lib/systemd-lib.nix:122:20:

          121|
          122|   attrsToSection = as:
             |                    ^
          123|     concatStrings (concatLists (mapAttrsToList (name: value:

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/nixos/lib/systemd-lib.nix:123:33:

          122|   attrsToSection = as:
          123|     concatStrings (concatLists (mapAttrsToList (name: value:
             |                                 ^
          124|       map (x: ''

       … while calling 'mapAttrsToList'

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:542:5:

          541|     # Attribute set to map over.
          542|     attrs:
             |     ^
          543|     map (name: f name attrs.${name}) (attrNames attrs);

       … while calling 'g'

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `systemd.services.systemd-networkd.unitConfig':

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:815:28:

          814|         # Process mkMerge and mkIf properties.
          815|         defs' = concatMap (m:
             |                            ^
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/mnt/archive/big/git/nixpkgs-master/nixos/modules/system/boot/systemd.nix':

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:816:137:

          815|         defs' = concatMap (m:
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          817|         ) defs;

       … while calling 'dischargeProperties'

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:887:25:

          886|   */
          887|   dischargeProperties = def:
             |                         ^
          888|     if def._type or "" == "merge" then

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/nixos/lib/systemd-lib.nix:296:12:

          295|           { Requisite = toString config.requisite; }
          296|         // optionalAttrs (config ? restartTriggers && config.restartTriggers != [])
             |            ^
          297|           { X-Restart-Triggers = "${pkgs.writeText "X-Restart-Triggers" (toString config.restartTriggers)}"; }

       … while calling 'optionalAttrs'

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:679:5:

          678|     # The attribute set to return if `cond` is `true`.
          679|     as:
             |     ^
          680|     if cond then as else {};

       … while calling 'g'

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `systemd.services.systemd-networkd.restartTriggers':

       … while calling anonymous lambda

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:815:28:

          814|         # Process mkMerge and mkIf properties.
          815|         defs' = concatMap (m:
             |                            ^
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/mnt/archive/big/git/nixpkgs-master/nixos/modules/system/boot/networkd.nix':

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:816:137:

          815|         defs' = concatMap (m:
          816|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          817|         ) defs;

       … while calling 'dischargeProperties'

         at /mnt/archive/big/git/nixpkgs-master/lib/modules.nix:887:25:

          886|   */
          887|   dischargeProperties = def:
             |                         ^
          888|     if def._type or "" == "merge" then

       … from call site

         at /mnt/archive/big/git/nixpkgs-master/nixos/modules/system/boot/networkd.nix:2824:27:

         2823|         reloadTriggers = unitFileSources reloadableUnitFiles;
         2824|         restartTriggers = unitFileSources nonReloadableUnitFiles ++ [
             |                           ^
         2825|           config.environment.etc."systemd/networkd.conf".source

       … while calling 'unitFileSources'

         at /mnt/archive/big/git/nixpkgs-master/nixos/modules/system/boot/networkd.nix:2820:27:

         2819|         nonReloadableUnitFiles = partitionedUnitFiles.wrong;
         2820|         unitFileSources = unitFiles: map (x: x.source) (attrValues unitFiles);
             |                           ^
         2821|       in {

       error: value is a set while a list was expected
```
