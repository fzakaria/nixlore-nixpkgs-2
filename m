From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: optionally build the Python module
Date: Mon, 28 Feb 2022 09:36:54 +0000
Message-ID: <153476.c1054065308@nixpkgs.nixlore.dev>
In-Reply-To: <153476@nixpkgs.nixlore.dev>
References: <153476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153476#issuecomment-1054065308
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit baffled about the test error to be honest. Couldn't manage to find the logs for the ofborg eval, but could repro a failure:
```console
❯ nix build .#unbound.tests --show-trace
error: anonymous function at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/pkgs/tools/networking/unbound/default.nix:1:1 called without required argument 'python'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|

       … while evaluating 'makeOverridable'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/customisation.nix:67:24:

           66|   */
           67|   makeOverridable = f: origArgs:
             |                        ^
           68|     let

       … from call site

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/customisation.nix:121:8:

          120|       auto = builtins.intersectAttrs (lib.functionArgs f) autoArgs;
          121|     in makeOverridable f (auto // args);
             |        ^
          122|

       … while evaluating 'callPackageWith'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/customisation.nix:117:35:

          116|   */
          117|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          118|     let

       … from call site

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/pkgs/top-level/all-packages.nix:11048:13:

        11047|
        11048|   unbound = callPackage ../tools/networking/unbound {};
             |             ^
        11049|

       … while evaluating anonymous lambda

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/pkgs/stdenv/generic/make-derivation.nix:156:13:

          155|       (map (drv: drv.__spliced.hostHost or drv) depsHostHost)
          156|       (map (drv: drv.crossDrv or drv) buildInputs)
             |             ^
          157|     ]

       … from call site

       … while evaluating 'getOutput'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/attrsets.nix:487:23:

          486|   */
          487|   getOutput = output: pkg:
             |                       ^
          488|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … from call site

       … while evaluating the attribute 'buildInputs' of the derivation 'gnutls-3.7.3'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'libmicrohttpd-0.9.71'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'systemd-249.7'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating 'check'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/types.nix:382:15:

          381|       name = "path";
          382|       check = x: isCoercibleToString x && builtins.substring 0 1 (toString x) == "/";
             |               ^
          383|       merge = mergeEqualOption;

       … from call site

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:649:22:

          648|       if isDefined then
          649|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                      ^
          650|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while evaluating anonymous lambda

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:649:17:

          648|       if isDefined then
          649|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                 ^
          650|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … from call site

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:649:12:

          648|       if isDefined then
          649|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |            ^
          650|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while evaluating the attribute 'value'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:660:27:

          659|     optionalValue =
          660|       if isDefined then { value = mergedValue; }
             |                           ^
          661|       else {};

       … while evaluating anonymous lambda

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/types.nix:391:14:

          390|       merge = loc: defs:
          391|         map (x: x.value) (filter (x: x ? value) (concatLists (imap1 (n: def:
             |              ^
          392|           imap1 (m: def':

       … from call site

       … while evaluating 'getOutput'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/attrsets.nix:487:23:

          486|   */
          487|   getOutput = output: pkg:
             |                       ^
          488|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/strings.nix:145:68:

          144|     paths:
          145|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));
             |                                                                    ^
          146|

       … from call site

       … while evaluating 'makeSearchPath'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/strings.nix:144:5:

          143|     # List of base paths
          144|     paths:
             |     ^
          145|     concatStringsSep ":" (map (path: path + "/" + subDir) (filter (x: x != null) paths));

       … from call site

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/strings.nix:164:11:

          163|     # List of packages
          164|     pkgs: makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |           ^
          165|

       … while evaluating 'makeSearchPathOutput'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/strings.nix:164:5:

          163|     # List of packages
          164|     pkgs: makeSearchPath subDir (map (lib.getOutput output) pkgs);
             |     ^
          165|

       … from call site

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/nixos/modules/config/nsswitch.nix:24:18:

           23|           inherit list;
           24|           path = makeLibraryPath list;
             |                  ^
           25|         };

       … while evaluating the attribute 'system.nssModules.path'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/nixos/modules/config/nsswitch.nix:24:11:

           23|           inherit list;
           24|           path = makeLibraryPath list;
             |           ^
           25|         };

       … while evaluating the attribute 'assertion'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/nixos/modules/config/nsswitch.nix:101:9:

          100|         # by forcing config.system.nssModules to [].
          101|         assertion = config.system.nssModules.path != "" -> config.services.nscd.enable;
             |         ^
          102|         message = "Loading NSS modules from system.nssModules (${config.system.nssModules.path}), requires services.nscd.enable being set to true.";

       … while evaluating anonymous lambda

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/nixos/modules/system/activation/top-level.nix:125:50:

          124|
          125|   failedAssertions = map (x: x.message) (filter (x: !x.assertion) config.assertions);
             |                                                  ^
          126|

       … from call site

       … while evaluating 'fold''

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/lists.nix:55:15:

           54|       len = length list;
           55|       fold' = n:
             |               ^
           56|         if n == len

       … from call site

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/lists.nix:59:8:

           58|         else op (elemAt list n) (fold' (n + 1));
           59|     in fold' 0;
             |        ^
           60|

       … while evaluating 'foldr'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/lists.nix:52:20:

           51|   */
           52|   foldr = op: nul: list:
             |                    ^
           53|     let

       … from call site

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/nixos/modules/system/activation/top-level.nix:132:12:

          131|   # Replace runtime dependencies
          132|   system = foldr ({ oldDependency, newDependency }: drv:
             |            ^
          133|       pkgs.replaceDependency { inherit oldDependency newDependency drv; }

       … while evaluating the attribute 'value'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:475:44:

          474|       defnsByName' = byName "config" (module: value:
          475|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          476|         ) configs;

       … while evaluating 'dischargeProperties'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:699:25:

          698|   */
          699|   dischargeProperties = def:
             |                         ^
          700|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:628:137:

          627|         defs' = concatMap (m:
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          629|         ) defs;

       … while evaluating definitions from `/nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating anonymous lambda

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:627:28:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                            ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:627:17:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                 ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:740:7:

          739|     in {
          740|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          741|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:641:9:

          640|       in {
          641|         values = defs''';
             |         ^
          642|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'mergedValue'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:647:5:

          646|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          647|     mergedValue =
             |     ^
          648|       if isDefined then

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'value'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:613:9:

          612|     in warnDeprecation opt //
          613|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          614|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/modules.nix:192:72:

          191|           # For definitions that have an associated option
          192|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          193|

       … from call site

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/attrsets.nix:304:20:

          303|               then recurse (path ++ [name]) value
          304|               else f (path ++ [name]) value;
             |                    ^
          305|         in mapAttrs g;

       … while evaluating 'g'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/attrsets.nix:301:19:

          300|           g =
          301|             name: value:
             |                   ^
          302|             if isAttrs value && cond value

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/lib/attrsets.nix:421:24:

          420|     let f = attrPath:
          421|       zipAttrsWith (n: values:
             |                        ^
          422|         let here = attrPath ++ [n]; in

       … from call site

       … while evaluating the attribute 'buildCommand' of the derivation 'nixos-vm'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'buildCommand' of the derivation 'nixos-test-driver-unbound'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'buildCommand' of the derivation 'vm-test-run-unbound'

       at /nix/store/krghg3givcbb4ih38j1lvh6mmk0878zn-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let
```
