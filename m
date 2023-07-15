From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `darwin.linux-builder`
Date: Sat, 15 Jul 2023 17:24:24 +0000
Message-ID: <243685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243685
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

`nix run nixpkgs#darwin.linux-builder`

### Build log
```txt
error:
       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'create-builder'
         whose name attribute is located at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'text' of derivation 'create-builder'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/pkgs/build-support/trivial-builders/default.nix:146:16:

          145|     runCommand name
          146|       { inherit text executable checkPhase allowSubstitutes preferLocalBuild;
             |                ^
          147|         passAsFile = [ "text" ];

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/nixos/modules/profiles/macos-builder.nix:160:67:

          159|           fi
          160|           KEYS="$(${hostPkgs.nix}/bin/nix-store --add "$KEYS")" ${lib.getExe config.system.build.vm}
             |                                                                   ^
          161|         '');

       … while calling 'getExe'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/meta.nix:146:12:

          145|   */
          146|   getExe = x:
             |            ^
          147|     "${lib.getBin x}/bin/${x.meta.mainProgram or (lib.getName x)}";

       … while evaluating derivation 'nixos-vm'
         whose name attribute is located at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'buildCommand' of derivation 'nixos-vm'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/pkgs/build-support/trivial-builders/default.nix:87:14:

           86|       enableParallelBuilding = true;
           87|       inherit buildCommand name;
             |              ^
           88|       passAsFile = [ "buildCommand" ]

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/attrsets.nix:780:24:

          779|     let f = attrPath:
          780|       zipAttrsWith (n: values:
             |                        ^
          781|         let here = attrPath ++ [n]; in

       … while calling 'g'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `system.build.toplevel':

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:783:28:

          782|         # Process mkMerge and mkIf properties.
          783|         defs' = concatMap (m:
             |                            ^
          784|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/nixos/modules/system/activation/top-level.nix':

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:784:137:

          783|         defs' = concatMap (m:
          784|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          785|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:855:25:

          854|   */
          855|   dischargeProperties = def:
             |                         ^
          856|     if def._type or "" == "merge" then

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/nixos/modules/system/activation/top-level.nix:101:12:

          100|   # Replace runtime dependencies
          101|   system = foldr ({ oldDependency, newDependency }: drv:
             |            ^
          102|       pkgs.replaceDependency { inherit oldDependency newDependency drv; }

       … while calling 'foldr'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/lists.nix:53:20:

           52|   */
           53|   foldr = op: nul: list:
             |                    ^
           54|     let

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/lists.nix:60:8:

           59|         else op (elemAt list n) (fold' (n + 1));
           60|     in fold' 0;
             |        ^
           61|

       … while calling 'fold''

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/lists.nix:56:15:

           55|       len = length list;
           56|       fold' = n:
             |               ^
           57|         if n == len

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/nixos/modules/system/activation/top-level.nix:94:50:

           93|
           94|   failedAssertions = map (x: x.message) (filter (x: !x.assertion) config.assertions);
             |                                                  ^
           95|

       … while calling 'g'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `virtualisation.directBoot.initrd':

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:793:19:

          792|           # Avoid sorting if we don't have to.
          793|           if any (def: def.value._type or "" == "order") defs''.values
             |                   ^
          794|           then sortProperties defs''.values

       … while evaluating derivation 'initrd-linux-6.1.38'
         whose name attribute is located at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'exportReferencesGraph' of derivation 'initrd-linux-6.1.38'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/pkgs/build-support/kernel/make-initrd.nix:107:3:

          106|   # See #36268.
          107|   exportReferencesGraph =
             |   ^
          108|     lib.zipListsWith

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/pkgs/build-support/kernel/make-initrd.nix:108:5:

          107|   exportReferencesGraph =
          108|     lib.zipListsWith
             |     ^
          109|       (x: i: [("closure-${toValidStoreName (baseNameOf x.symlink)}-${toString i}") x.object])

       … while calling 'zipListsWith'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/lists.nix:412:5:

          411|     # Second list
          412|     snd:
             |     ^
          413|     genList

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/lists.nix:414:45:

          413|     genList
          414|       (n: f (elemAt fst n) (elemAt snd n)) (min (length fst) (length snd));
             |                                             ^
          415|

       … while calling 'min'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/trivial.nix:243:12:

          242|   /* Return minimum of two numbers. */
          243|   min = x: y: if x < y then x else y;
             |            ^
          244|

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/nixos/modules/system/boot/stage-1.nix:379:13:

          378|         }
          379|       ] ++ (lib.mapAttrsToList
             |             ^
          380|         (symlink: options:

       … while calling 'mapAttrsToList'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/attrsets.nix:542:5:

          541|     # Attribute set to map over.
          542|     attrs:
             |     ^
          543|     map (name: f name attrs.${name}) (attrNames attrs);

       … while calling 'g'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `boot.initrd.extraFiles':

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:783:28:

          782|         # Process mkMerge and mkIf properties.
          783|         defs' = concatMap (m:
             |                            ^
          784|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/nixos/modules/tasks/swraid.nix':

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:784:137:

          783|         defs' = concatMap (m:
          784|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          785|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:855:25:

          854|   */
          855|   dischargeProperties = def:
             |                         ^
          856|     if def._type or "" == "merge" then

       … while calling 'g'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `boot.swraid.enable':

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:793:19:

          792|           # Avoid sorting if we don't have to.
          793|           if any (def: def.value._type or "" == "order") defs''.values
             |                   ^
          794|           then sortProperties defs''.values

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/nixos/modules/tasks/swraid.nix:27:17:

           26|       '';
           27|       default = lib.versionOlder config.system.stateVersion "23.11";
             |                 ^
           28|       defaultText = lib.mdDoc "`true` if stateVersion is older than 23.11";

       … while calling 'versionOlder'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/strings.nix:680:22:

          679|   */
          680|   versionOlder = v1: v2: compareVersions v2 v1 == 1;
             |                      ^
          681|

       … while calling 'g'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `system.stateVersion':

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:761:35:

          760|       # yield a value computed from the definitions
          761|       value = if opt ? apply then opt.apply res.mergedValue else res.mergedValue;
             |                                   ^
          762|

       … while calling 'apply'

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/nixos/modules/misc/version.nix:117:15:

          116|       # Doing this also means fixing the comment in nixos/modules/testing/test-instrumentation.nix
          117|       apply = v:
             |               ^
          118|         lib.warnIf (options.system.stateVersion.highestPrio == (lib.mkOptionDefault { }).priority)

       … from call site

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/nixos/modules/misc/version.nix:118:9:

          117|       apply = v:
          118|         lib.warnIf (options.system.stateVersion.highestPrio == (lib.mkOptionDefault { }).priority)
             |         ^
          119|           "system.stateVersion is not set, defaulting to ${v}. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion."

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/trivial.nix:357:50:

          356|   */
          357|   warnIf = cond: msg: if cond then warn msg else x: x;
             |                                                  ^
          358|

       … while calling anonymous lambda

         at /nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source/lib/modules.nix:793:19:

          792|           # Avoid sorting if we don't have to.
          793|           if any (def: def.value._type or "" == "order") defs''.values
             |                   ^
          794|           then sortProperties defs''.values

       error: The macOS linux builder should not need a stateVersion to be set, but a module
       has accessed stateVersion nonetheless.
       Please inspect the trace of the following command to figure out which module
       has a dependency on stateVersion.

         nix-instantiate --attr darwin.linux-builder --show-trace
```
### Additional context

After https://github.com/NixOS/nixpkgs/pull/183314, `swraid` uses `system.stateVersion` to determine its default value. That conflicts with the assumption of `darwin.linux-builder` that no `stateVersion` should be set.

### Notify maintainers

@Enzime @lheckemann

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/b6vnb230hgq98bbp7xpgszm7bk2m0bz5-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243685
