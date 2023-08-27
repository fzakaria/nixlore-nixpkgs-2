From: "PgBiel" <PgBiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Sun, 27 Aug 2023 01:34:34 +0000
Message-ID: <119433.c1694540746@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-1694540746
X-GitHub-Login: PgBiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just in case it can be of use to anyone, I made a workaround for this issue using `bindfs`:
>
> ```nix
> { config, pkgs, ... }:
> 
> {
>   system.fsPackages = [ pkgs.bindfs ];
>   fileSystems = let
>     mkRoSymBind = path: {
>       device = path;
>       fsType = "fuse.bindfs";
>       options = [ "ro" "resolve-symlinks" "x-gvfs-hide" ];
>     };
>     aggregatedFonts = pkgs.buildEnv {
>       name = "system-fonts";
>       paths = config.fonts.fonts;
>       pathsToLink = [ "/share/fonts" ];
>     };
>   in {
>     # Create an FHS mount to support flatpak host icons/fonts
>     "/usr/share/icons" = mkRoSymBind (config.system.path + "/share/icons");
>     "/usr/share/fonts" = mkRoSymBind (aggregatedFonts + "/share/fonts");
>   };
> }
> ```
>
> The main trick here is that `bindfs` resolves all symlink, allowing them to be accessed without letting `/nix` into the sandbox.

This seems to trigger an infinite recursion with the mountpoint valid path check and `boot.zfs.enabled` (...which I never set, and I also don't use ZFS) when there's a filesystem whose name (apparently) begins with a letter or with `/v` (...very specific, yeah). I include some more detailed info below.

(Not sure if this is an issue with NixOS or with the shared code (or something I messed up)... I could open a separate issue if it's the former.)

**Edit:** I'm failing to make a properly shareable minimal example, sorry for that - so it's more likely that it's my fault than otherwise. But, in case anyone else stumbles upon this, setting the filesystem name to a known working name - such as `/root-var` instead of `/var` - while changing the `mountPoint`  attribute to the actual mount point seems to fix it.

Full stack trace
```
warning: Git tree '/mnt/etc/nixos' is dirty
evaluating flake...
error:
       … while checking flake output 'nixosConfigurations'

       at /nix/store/2y86pqz62s6v3yjb6qi0hvsxvbx7i3i1-source/flake.nix:29:7:

           28|       # export NixOS configs from there
           29|       nixosConfigurations =
             |       ^
           30|         import ./outputs/nixos-conf.nix { inherit inputs system; };

       … while checking the NixOS configuration 'nixosConfigurations.pgnixospc'

       at /nix/store/2y86pqz62s6v3yjb6qi0hvsxvbx7i3i1-source/outputs/nixos-conf.nix:20:3:

           19|   # Pg NixOS PC
           20|   pgnixospc = mkHost "pgnixospc" ../hosts/pgnixospc {
             |   ^
           21|     users."pgbiel" = {

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:812:24:

          811|     let f = attrPath:
          812|       zipAttrsWith (n: values:
             |                        ^
          813|         let here = attrPath ++ [n]; in

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the attribute 'value'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:759:9:

          758|     in warnDeprecation opt //
          759|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          760|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:794:5:

          793|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          794|     mergedValue =
             |     ^
          795|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:788:9:

          787|       in {
          788|         values = defs''';
             |         ^
          789|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:887:7:

          886|     in {
          887|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          888|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:774:17:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                 ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:774:28:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                            ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:775:137:

          774|         defs' = concatMap (m:
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          776|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … while evaluating the attribute 'value'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:599:44:

          598|       defnsByName' = byName "config" (module: value:
          599|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          600|         ) configs;

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/modules/system/activation/top-level.nix:131:12:

          130|   # Replace runtime dependencies
          131|   system = foldr ({ oldDependency, newDependency }: drv:
             |            ^
          132|       pkgs.replaceDependency { inherit oldDependency newDependency drv; }

       … while calling 'foldr'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:53:20:

           52|   */
           53|   foldr = op: nul: list:
             |                    ^
           54|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:60:8:

           59|         else op (elemAt list n) (fold' (n + 1));
           60|     in fold' 0;
             |        ^
           61|

       … while calling 'fold''

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:56:15:

           55|       len = length list;
           56|       fold' = n:
             |               ^
           57|         if n == len

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the attribute 'value'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:759:9:

          758|     in warnDeprecation opt //
          759|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          760|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `assertions':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:794:5:

          793|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          794|     mergedValue =
             |     ^
          795|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:788:9:

          787|       in {
          788|         values = defs''';
             |         ^
          789|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:887:7:

          886|     in {
          887|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          888|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:774:17:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                 ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:774:28:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                            ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/modules/tasks/filesystems/zfs.nix':

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:775:137:

          774|         defs' = concatMap (m:
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          776|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … while evaluating the attribute 'condition'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:951:14:

          950|     { _type = "if";
          951|       inherit condition content;
             |              ^
          952|     };

       … while evaluating the attribute 'condition'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:951:14:

          950|     { _type = "if";
          951|       inherit condition content;
             |              ^
          952|     };

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the attribute 'value'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:759:9:

          758|     in warnDeprecation opt //
          759|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          760|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `boot.zfs.enabled':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:794:5:

          793|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          794|     mergedValue =
             |     ^
          795|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:788:9:

          787|       in {
          788|         values = defs''';
             |         ^
          789|         inherit (defs'') highestPrio;

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:784:14:

          783|           # Avoid sorting if we don't have to.
          784|           if any (def: def.value._type or "" == "order") defs''.values
             |              ^
          785|           then sortProperties defs''.values

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:784:19:

          783|           # Avoid sorting if we don't have to.
          784|           if any (def: def.value._type or "" == "order") defs''.values
             |                   ^
          785|           then sortProperties defs''.values

       … while evaluating the attribute 'value._type'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:885:73:

          884|       highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
          885|       strip = def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
             |                                                                         ^
          886|     in {

       … while evaluating the attribute 'value.content'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:966:14:

          965|     { _type = "override";
          966|       inherit priority content;
             |              ^
          967|     };

       … while evaluating the attribute 'default'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/modules/tasks/filesystems/zfs.nix:217:9:

          216|         type = types.bool;
          217|         default = inInitrd || inSystem;
             |         ^
          218|         defaultText = literalMD "`true` if ZFS filesystem support is enabled";

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the attribute 'value'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:759:9:

          758|     in warnDeprecation opt //
          759|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          760|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `boot.initrd.supportedFilesystems':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:794:5:

          793|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          794|     mergedValue =
             |     ^
          795|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:788:9:

          787|       in {
          788|         values = defs''';
             |         ^
          789|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:887:7:

          886|     in {
          887|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          888|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:774:17:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                 ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:774:28:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                            ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/modules/system/boot/stage-1.nix':

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:775:137:

          774|         defs' = concatMap (m:
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          776|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:852:11:

          851|         if def.condition then
          852|           dischargeProperties def.content
             |           ^
          853|         else

       … while calling 'dischargeProperties'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … while evaluating the attribute 'content'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:951:14:

          950|     { _type = "if";
          951|       inherit condition content;
             |              ^
          952|     };

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:812:24:

          811|     let f = attrPath:
          812|       zipAttrsWith (n: values:
             |                        ^
          813|         let here = attrPath ++ [n]; in

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/types.nix:563:29:

          562|       merge = loc: defs:
          563|         zipAttrsWith (name: defs:
             |                             ^
          564|           let merged = mergeDefinitions (loc ++ [name]) elemType defs;

       … while evaluating the attribute 'optionalValue.value'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:806:5:

          805|
          806|     optionalValue =
             |     ^
          807|       if isDefined then { value = mergedValue; }

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:788:9:

          787|       in {
          788|         values = defs''';
             |         ^
          789|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:887:7:

          886|     in {
          887|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          888|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:774:17:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                 ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:774:28:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                            ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/modules/tasks/filesystems.nix':

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:775:137:

          774|         defs' = concatMap (m:
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          776|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … while evaluating the attribute 'value'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/types.nix:569:58:

          568|         # Push down position info.
          569|         (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs);
             |                                                          ^
          570|       emptyValue = { value = {}; };

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:88:39:

           87|         then value
           88|         else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                                       ^
           89|     in atDepth 0;

       … while calling 'atDepth'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:85:17:

           84|       len = length attrPath;
           85|       atDepth = n:
             |                 ^
           86|         if n == len

       … while evaluating the attribute 'value'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:599:44:

          598|       defnsByName' = byName "config" (module: value:
          599|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          600|         ) configs;

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/modules/tasks/filesystems.nix:14:18:

           13|
           14|   fileSystems' = toposort fsBefore (attrValues config.fileSystems);
             |                  ^
           15|

       … while calling 'toposort'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:470:18:

          469|       dfsthis = listDfs true before list;
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);
             |                  ^
          471|     in

       … while calling 'toposort'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:467:22:

          466|    */
          467|   toposort = before: list:
             |                      ^
          468|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:469:17:

          468|     let
          469|       dfsthis = listDfs true before list;
             |                 ^
          470|       toporest = toposort before (dfsthis.visited ++ dfsthis.rest);

       … while calling 'listDfs'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:428:35:

          427|    */
          428|   listDfs = stopOnCycles: before: list:
             |                                   ^
          429|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:443:8:

          442|                           (tail b.right ++ b.wrong);
          443|     in dfs' (head list) [] (tail list);
             |        ^
          444|

       … while calling 'dfs''

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:430:27:

          429|     let
          430|       dfs' = us: visited: rest:
             |                           ^
          431|         let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:433:15:

          432|           c = filter (x: before x us) visited;
          433|           b = partition (x: before x us) rest;
             |               ^
          434|         in if stopOnCycles && (length c > 0)

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:433:26:

          432|           c = filter (x: before x us) visited;
          433|           b = partition (x: before x us) rest;
             |                          ^
          434|         in if stopOnCycles && (length c > 0)

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/lists.nix:433:29:

          432|           c = filter (x: before x us) visited;
          433|           b = partition (x: before x us) rest;
             |                             ^
          434|         in if stopOnCycles && (length c > 0)

       … while calling 'fsBefore'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/lib/utils.nix:17:17:

           16|   # Check whenever `b` depends on `a` as a fileSystem
           17|   fsBefore = a: b:
             |                 ^
           18|     let

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/lib/utils.nix:38:8:

           37|
           38|     in hasPrefix a'.mountPoint b'.device
             |        ^
           39|     || hasPrefix a'.mountPoint b'.mountPoint

       … while calling 'hasPrefix'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/strings.nix:258:5:

          257|     # Input string
          258|     str:
             |     ^
          259|     # Before 23.05, paths would be copied to the store before converting them

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/strings.nix:261:5:

          260|     # to strings and comparing. This was surprising and confusing.
          261|     warnIf
             |     ^
          262|       (isPath pref)

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/trivial.nix:357:50:

          356|   */
          357|   warnIf = cond: msg: if cond then warn msg else x: x;
             |                                                  ^
          358|

       … while evaluating the attribute 'device'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/lib/utils.nix:30:37:

           29|       normalisePath = path: "${path}${optionalString (!(hasSuffix "/" path)) "/"}";
           30|       normalise = mount: mount // { device = normalisePath (toString mount.device);
             |                                     ^
           31|                                     mountPoint = normalisePath mount.mountPoint;

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/lib/utils.nix:30:46:

           29|       normalisePath = path: "${path}${optionalString (!(hasSuffix "/" path)) "/"}";
           30|       normalise = mount: mount // { device = normalisePath (toString mount.device);
             |                                              ^
           31|                                     mountPoint = normalisePath mount.mountPoint;

       … while calling 'normalisePath'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/lib/utils.nix:29:23:

           28|       # though, this is not a problem: "/aaa/" is not a prefix of "/aaaa/".
           29|       normalisePath = path: "${path}${optionalString (!(hasSuffix "/" path)) "/"}";
             |                       ^
           30|       normalise = mount: mount // { device = normalisePath (toString mount.device);

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the attribute 'value'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:759:9:

          758|     in warnDeprecation opt //
          759|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          760|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `fileSystems."/usr/share/icons".device':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:794:5:

          793|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          794|     mergedValue =
             |     ^
          795|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:788:9:

          787|       in {
          788|         values = defs''';
             |         ^
          789|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:887:7:

          886|     in {
          887|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          888|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:774:17:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                 ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:774:28:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                            ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/2y86pqz62s6v3yjb6qi0hvsxvbx7i3i1-source/system/x11/fonts/fhs-workaround.nix':

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:775:137:

          774|         defs' = concatMap (m:
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          776|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … while evaluating the attribute 'value'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:599:44:

          598|       defnsByName' = byName "config" (module: value:
          599|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          600|         ) configs;

       … while evaluating the attribute 'passAsFile' of the derivation 'system-path'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/pkgs/stdenv/generic/make-derivation.nix:303:7:

          302|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          303|       name =
             |       ^
          304|         let

       … while evaluating the attribute 'passAsFile'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/pkgs/build-support/buildenv/default.nix:77:5:

           76|     # XXX: The size is somewhat arbitrary
           77|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |     ^
           78|   }

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling 'g'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the attribute 'value'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:759:9:

          758|     in warnDeprecation opt //
          759|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          760|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `environment.systemPackages':

       … while evaluating the attribute 'mergedValue'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:794:5:

          793|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          794|     mergedValue =
             |     ^
          795|       if isDefined then

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:788:9:

          787|       in {
          788|         values = defs''';
             |         ^
          789|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:887:7:

          886|     in {
          887|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          888|       inherit highestPrio;

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:774:17:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                 ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while calling anonymous lambda

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:774:28:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                            ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/nixos/modules/tasks/filesystems/zfs.nix':

       … while evaluating call site

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:775:137:

          774|         defs' = concatMap (m:
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          776|         ) defs;

       … while calling 'dischargeProperties'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … while evaluating the attribute 'condition'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:951:14:

          950|     { _type = "if";
          951|       inherit condition content;
             |              ^
          952|     };

       … while evaluating the attribute 'condition'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:951:14:

          950|     { _type = "if";
          951|       inherit condition content;
             |              ^
          952|     };

       … while evaluating the attribute 'condition'

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:951:14:

          950|     { _type = "if";
          951|       inherit condition content;
             |              ^
          952|     };

       error: infinite recursion encountered

       at /nix/store/pbh1jb88mn0sy1rw0azn9jml172pxjpq-source/lib/modules.nix:951:14:

          950|     { _type = "if";
          951|       inherit condition content;
             |              ^
          952|     };
```
`system/x11/fonts/fhs-workaround.nix` (with `pgopts.x11.fonts.fhs-workaround.enable = true;` elsewhere)

Verbatim copy of the suggested code:
```nix
# Workaround for fonts and icons in weird locations

{ pkgs, config, lib, ... }:

let
  # just make our config path shorter
  cfg = config.pgopts.x11.fonts;
in
{
  options.pgopts.x11.fonts.fhs-workaround.enable = lib.mkEnableOption "Enable workaround for FHS locations for fonts (and icons).";

  config = lib.mkIf (cfg.enable && cfg.fhs-workaround.enable) {
    # bindfs is basically mount --bind
    system.fsPackages = [ pkgs.bindfs ];

    fileSystems =
      let
        mkRoSymBind = path: {
          device = path;
          fsType = "fuse.bindfs";
          # resolve-symlinks => no more fonts as symlinks
          options = [ "ro" "resolve-symlinks" "x-gvfs-hide" ];
        };
        aggregatedFonts = pkgs.buildEnv {
          name = "system-fonts";
          paths = config.fonts.fonts;
          pathsToLink = [ "/share/fonts" ];
        };
      in
      {
        # Create an FHS mount to support flatpak host icons/fonts
        "/usr/share/icons" = mkRoSymBind (config.system.path + "/share/icons");
        "/usr/share/fonts" = mkRoSymBind (aggregatedFonts + "/share/fonts");
      };
  };
}
```
Hardware config

Commenting out the line with `/var` makes the error stop. (Conversely, the error still happens when all lines but the `/var` one are commented out.)
Replacing it with e.g. `fileSystems."/var" = {};` or `fileSystems."/var/log" = {};` or `fileSystems."/v" = root-subvolume "var";` or `fileSystems."var" = {};` or `fileSystems."root-var" = root-subvolume "var" // { mountPoint = "/var"; };` does not fix the error. Removing `/v` or adding a slash before the `r` (or other letters) in `root` in the name fixes it.
```nix
# PC hardware config (AMD CPU & AMD GPU)
{ config, lib, pkgs, modulesPath, ... }:

let
  home-subvolume = name:
    {
      device = "/dev/disk/by-label/NIXHOME";
      fsType = "btrfs";
      options = [ "compress-force=zstd" "discard=async" "subvol=${name}" ];
      depends = [ "/home" ];
    };

  root-subvolume = name:
    {
      device = "/dev/disk/by-label/NIXROOT";
      fsType = "btrfs";
      options = [ "compress-force=zstd" "discard=async" "noatime" "subvol=${name}" ];
    };
in
{
  imports =
    [
      (modulesPath + "/installer/scan/not-detected.nix")
    ];

  boot.initrd.availableKernelModules = [ "xhci_pci" "ahci" "nvme" "usb_storage" "usbhid" "sd_mod" ];
  boot.initrd.kernelModules = [ "dm-snapshot" ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  # Root subvolumes
  fileSystems."/" = root-subvolume "root";
  fileSystems."/nix" = root-subvolume "nix";
  fileSystems."/var" = root-subvolume "var";  # <--- "bad" line
  fileSystems."/.snapshots" = root-subvolume ".snapshots";

  # Home subvolumes
  fileSystems."/home" = home-subvolume "homeroot" // {
    depends = [ ];

    # not decrypted by grub => specify here
    # (we use keyfile to not require double passphrase)
    encrypted = {
      enable = true;
      label = "crypthome";
      blkDev = "/dev/disk/by-partlabel/NIXENCHOME";
      # keyFile already specified by configuration.nix
    };
  };

  # for the filesystems below, 'crypthome' will already be decrypted,
  # so no need to specify 'encrypted' again
  fileSystems."/home/pgbiel" = home-subvolume "pgbiel";
  fileSystems."/home/pgbiel/Downloads" = home-subvolume "pgbiel/Downloads";
  fileSystems."/home/pgbiel/.cache" = home-subvolume "pgbiel/.cache";
  fileSystems."/home/pgbiel/.snapshots" = home-subvolume "pgbiel/.snapshots";

  # ESP / EFI boot partition
  fileSystems."/boot/efi" =
    {
      device = "/dev/disk/by-label/NIXBOOT";
      fsType = "vfat";
    };

  # Old SUSE /home partition (data storage)
  fileSystems."/mnt/susehome" =
    {
      device = "/dev/disk/by-label/SUSEHOME";
      fsType = "btrfs";
      options = [ "compress-force=zstd:3" ];
      encrypted = {
        enable = true;
        label = "cryptsusehome";
        blkDev = "/dev/disk/by-partlabel/SUSEENCHOME";
        # keyFile already specified by configuration.nix
      };
    };

  # decrypt / partition before boot
  boot.initrd.luks.devices."cryptroot" = {
    device = "/dev/disk/by-partlabel/NIXENCROOT";

    # this is a LVM partition we're decrypting
    preLVM = true;

    # allow TRIM support, if the SSD supports it
    allowDiscards = true;

    # keyFile is already specified by configuration.nix
  };

  swapDevices =
    [{ device = "/dev/disk/by-label/NIXSWAP"; }];

  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
  # (the default) this is the recommended approach. When using systemd-networkd it's
  # still possible to use this option, but it's recommended to use it in conjunction
  # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
  networking.useDHCP = lib.mkDefault true;
  # networking.interfaces.enp4s0.useDHCP = lib.mkDefault true;
  # networking.interfaces.wlp3s0.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
```
