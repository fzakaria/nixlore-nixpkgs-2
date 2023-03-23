From: "yswtrue" <yswtrue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sudo nixos-rebuild switch --flake
Date: Thu, 23 Mar 2023 06:09:10 +0000
Message-ID: <222677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222677
X-GitHub-Login: yswtrue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. sudo nixos-rebuild switch --flake .#code01 --show-trace

### Build log
```
warning: Git tree '/home/yswtrue/Code/nixos-config' is dirty
warning: input 'nurpkgs' has an override for a non-existent input 'nixpkgs'
building the system configuration...
warning: Git tree '/home/yswtrue/Code/nixos-config' is dirty
warning: input 'nurpkgs' has an override for a non-existent input 'nixpkgs'
error:
       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:776:24:

          775|     let f = attrPath:
          776|       zipAttrsWith (n: values:
             |                        ^
          777|         let here = attrPath ++ [n]; in

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:274:72:

          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          275|

       … while evaluating the attribute 'value'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:752:9:

          751|     in warnDeprecation opt //
          752|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          753|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:787:5:

          786|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          787|     mergedValue =
             |     ^
          788|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:781:9:

          780|       in {
          781|         values = defs''';
             |         ^
          782|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:880:7:

          879|     in {
          880|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          881|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:767:17:

          766|         # Process mkMerge and mkIf properties.
          767|         defs' = concatMap (m:
             |                 ^
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:767:28:

          766|         # Process mkMerge and mkIf properties.
          767|         defs' = concatMap (m:
             |                            ^
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:768:137:

          767|         defs' = concatMap (m:
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          769|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:839:25:

          838|   */
          839|   dischargeProperties = def:
             |                         ^
          840|     if def._type or "" == "merge" then

       … while evaluating the attribute 'value'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:592:44:

          591|       defnsByName' = byName "config" (module: value:
          592|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          593|         ) configs;

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/modules/system/activation/top-level.nix:129:12:

          128|   # Replace runtime dependencies
          129|   system = foldr ({ oldDependency, newDependency }: drv:
             |            ^
          130|       pkgs.replaceDependency { inherit oldDependency newDependency drv; }

       … while calling 'foldr'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:53:20:

           52|   */
           53|   foldr = op: nul: list:
             |                    ^
           54|     let

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:60:8:

           59|         else op (elemAt list n) (fold' (n + 1));
           60|     in fold' 0;
             |        ^
           61|

       … while calling 'fold''

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:56:15:

           55|       len = length list;
           56|       fold' = n:
             |               ^
           57|         if n == len

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:274:72:

          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          275|

       … while evaluating the attribute 'value'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:752:9:

          751|     in warnDeprecation opt //
          752|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          753|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `assertions':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:787:5:

          786|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          787|     mergedValue =
             |     ^
          788|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:781:9:

          780|       in {
          781|         values = defs''';
             |         ^
          782|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:880:7:

          879|     in {
          880|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          881|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:767:17:

          766|         # Process mkMerge and mkIf properties.
          767|         defs' = concatMap (m:
             |                 ^
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:767:28:

          766|         # Process mkMerge and mkIf properties.
          767|         defs' = concatMap (m:
             |                            ^
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/modules/tasks/filesystems/zfs.nix':

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:768:137:

          767|         defs' = concatMap (m:
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          769|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:839:25:

          838|   */
          839|   dischargeProperties = def:
             |                         ^
          840|     if def._type or "" == "merge" then

       … while evaluating the attribute 'condition'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:910:14:

          909|     { _type = "if";
          910|       inherit condition content;
             |              ^
          911|     };

       … while evaluating the attribute 'condition'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:910:14:

          909|     { _type = "if";
          910|       inherit condition content;
             |              ^
          911|     };

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:274:72:

          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          275|

       … while evaluating the attribute 'value'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:752:9:

          751|     in warnDeprecation opt //
          752|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          753|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `boot.zfs.enabled':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:787:5:

          786|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          787|     mergedValue =
             |     ^
          788|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:781:9:

          780|       in {
          781|         values = defs''';
             |         ^
          782|         inherit (defs'') highestPrio;

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:777:14:

          776|           # Avoid sorting if we don't have to.
          777|           if any (def: def.value._type or "" == "order") defs''.values
             |              ^
          778|           then sortProperties defs''.values

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:777:19:

          776|           # Avoid sorting if we don't have to.
          777|           if any (def: def.value._type or "" == "order") defs''.values
             |                   ^
          778|           then sortProperties defs''.values

       … while evaluating the attribute 'value._type'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:878:73:

          877|       highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
          878|       strip = def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
             |                                                                         ^
          879|     in {

       … while evaluating the attribute 'value.content'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:925:14:

          924|     { _type = "override";
          925|       inherit priority content;
             |              ^
          926|     };

       … while evaluating the attribute 'default'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/modules/tasks/filesystems/zfs.nix:216:9:

          215|         type = types.bool;
          216|         default = inInitrd || inSystem;
             |         ^
          217|         defaultText = literalMD "`true` if ZFS filesystem support is enabled";

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:274:72:

          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          275|

       … while evaluating the attribute 'value'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:752:9:

          751|     in warnDeprecation opt //
          752|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          753|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `boot.initrd.supportedFilesystems':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:787:5:

          786|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          787|     mergedValue =
             |     ^
          788|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:781:9:

          780|       in {
          781|         values = defs''';
             |         ^
          782|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:880:7:

          879|     in {
          880|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          881|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:767:17:

          766|         # Process mkMerge and mkIf properties.
          767|         defs' = concatMap (m:
             |                 ^
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:767:28:

          766|         # Process mkMerge and mkIf properties.
          767|         defs' = concatMap (m:
             |                            ^
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/modules/system/boot/stage-1.nix':

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:768:137:

          767|         defs' = concatMap (m:
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          769|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:839:25:

          838|   */
          839|   dischargeProperties = def:
             |                         ^
          840|     if def._type or "" == "merge" then

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:845:11:

          844|         if def.condition then
          845|           dischargeProperties def.content
             |           ^
          846|         else

       … while calling 'dischargeProperties'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:839:25:

          838|   */
          839|   dischargeProperties = def:
             |                         ^
          840|     if def._type or "" == "merge" then

       … while evaluating the attribute 'content'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:910:14:

          909|     { _type = "if";
          910|       inherit condition content;
             |              ^
          911|     };

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:776:24:

          775|     let f = attrPath:
          776|       zipAttrsWith (n: values:
             |                        ^
          777|         let here = attrPath ++ [n]; in

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/types.nix:546:29:

          545|       merge = loc: defs:
          546|         zipAttrsWith (name: defs:
             |                             ^
          547|           let merged = mergeDefinitions (loc ++ [name]) elemType defs;

       … while evaluating the attribute 'optionalValue.value'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:799:5:

          798|
          799|     optionalValue =
             |     ^
          800|       if isDefined then { value = mergedValue; }

       … while evaluating the attribute 'values'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:781:9:

          780|       in {
          781|         values = defs''';
             |         ^
          782|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:880:7:

          879|     in {
          880|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          881|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:767:17:

          766|         # Process mkMerge and mkIf properties.
          767|         defs' = concatMap (m:
             |                 ^
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:767:28:

          766|         # Process mkMerge and mkIf properties.
          767|         defs' = concatMap (m:
             |                            ^
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/modules/tasks/filesystems.nix':

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:768:137:

          767|         defs' = concatMap (m:
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          769|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:839:25:

          838|   */
          839|   dischargeProperties = def:
             |                         ^
          840|     if def._type or "" == "merge" then

       … while evaluating the attribute 'value'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/types.nix:552:58:

          551|         # Push down position info.
          552|         (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs);
             |                                                          ^
          553|       emptyValue = { value = {}; };

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:88:39:

           87|         then value
           88|         else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                                       ^
           89|     in atDepth 0;

       … while calling 'atDepth'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:85:17:

           84|       len = length attrPath;
           85|       atDepth = n:
             |                 ^
           86|         if n == len

       … while evaluating the attribute 'value'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:592:44:

          591|       defnsByName' = byName "config" (module: value:
          592|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          593|         ) configs;

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/modules/tasks/filesystems.nix:14:18:

           13|
           14|   fileSystems' = toposort fsBefore (attrValues config.fileSystems);
             |                  ^
           15|

       … while calling 'toposort'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:469:17:

          468|     let
          469|       dfsthis = listDfs true before list;
             |                 ^
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);

       … while calling 'listDfs'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:428:35:

          427|    */
          428|   listDfs = stopOnCycles: before: list:
             |                                   ^
          429|     let

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:443:8:

          442|                           (tail b.right ++ b.wrong);
          443|     in dfs' (head list) [] (tail list);
             |        ^
          444|

       … while calling 'dfs''

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:430:27:

          429|     let
          430|       dfs' = us: visited: rest:
             |                           ^
          431|         let

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:433:15:

          432|           c = filter (x: before x us) visited;
          433|           b = partition (x: before x us) rest;
             |               ^
          434|         in if stopOnCycles && (length c > 0)

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:433:26:

          432|           c = filter (x: before x us) visited;
          433|           b = partition (x: before x us) rest;
             |                          ^
          434|         in if stopOnCycles && (length c > 0)

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/lists.nix:433:29:

          432|           c = filter (x: before x us) visited;
          433|           b = partition (x: before x us) rest;
             |                             ^
          434|         in if stopOnCycles && (length c > 0)

       … while calling 'fsBefore'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/lib/utils.nix:17:17:

           16|   # Check whenever `b` depends on `a` as a fileSystem
           17|   fsBefore = a: b:
             |                 ^
           18|     let

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/lib/utils.nix:38:8:

           37|
           38|     in hasPrefix a'.mountPoint b'.device
             |        ^
           39|     || hasPrefix a'.mountPoint b'.mountPoint

       … while calling 'hasPrefix'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/strings.nix:243:5:

          242|     # Input string
          243|     str: substring 0 (stringLength pref) str == pref;
             |     ^
          244|

       … while evaluating the attribute 'device'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/lib/utils.nix:30:37:

           29|       normalisePath = path: "${path}${optionalString (!(hasSuffix "/" path)) "/"}";
           30|       normalise = mount: mount // { device = normalisePath (toString mount.device);
             |                                     ^
           31|                                     mountPoint = normalisePath mount.mountPoint;

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/lib/utils.nix:30:46:

           29|       normalisePath = path: "${path}${optionalString (!(hasSuffix "/" path)) "/"}";
           30|       normalise = mount: mount // { device = normalisePath (toString mount.device);
             |                                              ^
           31|                                     mountPoint = normalisePath mount.mountPoint;

       … while calling 'normalisePath'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/lib/utils.nix:29:23:

           28|       # though, this is not a problem: "/aaa/" is not a prefix of "/aaaa/".
           29|       normalisePath = path: "${path}${optionalString (!(hasSuffix "/" path)) "/"}";
             |                       ^
           30|       normalise = mount: mount // { device = normalisePath (toString mount.device);

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:274:72:

          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          275|

       … while evaluating the attribute 'value'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:752:9:

          751|     in warnDeprecation opt //
          752|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          753|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `fileSystems."/usr/share/fonts".device':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:787:5:

          786|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          787|     mergedValue =
             |     ^
          788|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:781:9:

          780|       in {
          781|         values = defs''';
             |         ^
          782|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:880:7:

          879|     in {
          880|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          881|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:767:17:

          766|         # Process mkMerge and mkIf properties.
          767|         defs' = concatMap (m:
             |                 ^
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:767:28:

          766|         # Process mkMerge and mkIf properties.
          767|         defs' = concatMap (m:
             |                            ^
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/pn907jawwyflbgc9blfj63vbjh4m3gwn-source/nixos/configuration.nix':

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:768:137:

          767|         defs' = concatMap (m:
          768|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          769|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:839:25:

          838|   */
          839|   dischargeProperties = def:
             |                         ^
          840|     if def._type or "" == "merge" then

       … while evaluating the attribute 'value'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:592:44:

          591|       defnsByName' = byName "config" (module: value:
          592|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          593|         ) configs;

       … while evaluating the attribute 'passAsFile' of the derivation 'system-fonts'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/pkgs/stdenv/generic/make-derivation.nix:302:7:

          301|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          302|       name =
             |       ^
          303|         let

       … while evaluating the attribute 'passAsFile'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/pkgs/build-support/buildenv/default.nix:77:5:

           76|     # XXX: The size is somewhat arbitrary
           77|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |     ^
           78|   }

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/types.nix:492:14:

          491|       merge = loc: defs:
          492|         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
             |              ^
          493|           imap1 (m: def':

       … while evaluating the attribute 'value'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:800:27:

          799|     optionalValue =
          800|       if isDefined then { value = mergedValue; }
             |                           ^
          801|       else {};

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:789:12:

          788|       if isDefined then
          789|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |            ^
          790|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling anonymous lambda

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:789:17:

          788|       if isDefined then
          789|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                 ^
          790|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while evaluating call site

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/modules.nix:789:22:

          788|       if isDefined then
          789|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                      ^
          790|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling 'check'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/lib/types.nix:482:15:

          481|       descriptionClass = "noun";
          482|       check = x: isStringLike x && builtins.substring 0 1 (toString x) == "/";
             |               ^
          483|       merge = mergeEqualOption;

       … while evaluating the attribute 'postInstall' of the derivation 'font-xfree86-type1-1.0.4'

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/pkgs/stdenv/generic/make-derivation.nix:302:7:

          301|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          302|       name =
             |       ^
          303|         let

       error: value is null while a float was expected

       at /nix/store/2yf8ybi63pc8kjl45d2ll6cg69ch9pv4-source/nixos/modules/services/x11/xserver.nix:152:14:

          151|       # Note: the XLFD font size is in decipoints.
          152|       size = 2.39583 * cfg.dpi;
             |              ^
          153|       sizeString = builtins.head (builtins.split "\\." (toString size));
```
### Additional context
```
[user@system:~]$ nix flake info                                                                                                                                                 
warning: 'nix flake info' is a deprecated alias for 'nix flake metadata'
warning: Git tree '/home/yswtrue/Code/nixos-config' is dirty
warning: input 'nurpkgs' has an override for a non-existent input 'nixpkgs'
Resolved URL:  git+file:///home/yswtrue/Code/nixos-config
Locked URL:    git+file:///home/yswtrue/Code/nixos-config
Description:   You new nix config
Path:          /nix/store/pn907jawwyflbgc9blfj63vbjh4m3gwn-source
Last modified: 2023-01-08 10:19:56
Inputs:
├───hardware: github:nixos/nixos-hardware/a4bc66709604ab78abc575b60baa6d23ae027a59
├───home-manager: github:nix-community/home-manager/363c46b2480f1b73ec37cf68caac61f5daa82a2e
│   ├───nixpkgs follows input 'nixpkgs'
│   └───utils: github:numtide/flake-utils/3db36a8b464d0c4532ba1c7dda728f4576d6d073
├───nix-alien: github:thiagokokada/nix-alien/eea485724b4c7cab98076dd30b081196eb25abdb
│   ├───flake-compat: github:edolstra/flake-compat/35bb57c0c8d8b62bbfd284272c928ceb64ddbde9
│   ├───flake-utils: github:numtide/flake-utils/3db36a8b464d0c4532ba1c7dda728f4576d6d073
│   ├───nix-index-database: github:Mic92/nix-index-database/b61432cc89bb6d16aa30cf546e8dca3d4fea006b
│   │   └───nixpkgs follows input 'nix-alien/nixpkgs'
│   └───nixpkgs follows input 'nixpkgs'
├───nix-ld: github:Mic92/nix-ld/c60c83390beeccbc365206dfb9cd9c3c359c98b2
│   ├───nixpkgs follows input 'nixpkgs'
│   └───utils: github:numtide/flake-utils/5aed5285a952e0b949eb3ba02c12fa4fcfef535f
├───nixpkgs: github:nixos/nixpkgs/19cf008bb18e47b6e3b4e16e32a9a4bdd4b45f7e
├───nurpkgs: github:nix-community/NUR/696f8ada818d3a42e80460b024589a62270b827f
└───sops-nix: github:mic92/sops-nix/d8827a8368c307fbc6ed594c9a31d619e7360bed
    ├───nixpkgs follows input 'nixpkgs'
    └───nixpkgs-stable: github:NixOS/nixpkgs/c3912035d00ef755ab19394488b41feab95d2e40
```
### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7, NixOS, 23.05 (Stoat), 23.05.20230319.60c1d71`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/y34pw71w25ay4j5bm5239m8gw0pp4w63-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222677
