From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add qemuOvmfPackage option
Date: Sat, 09 Oct 2021 18:30:07 +0000
Message-ID: <141115.c939341737@nixpkgs.nixlore.dev>
In-Reply-To: <141115@nixpkgs.nixlore.dev>
References: <141115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141115#issuecomment-939341737
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, before opening this PR I also tried to create an overlay:
```nix
# Also tried `final.OVMF-secureBoot`, same result
{ nixpkgs.overlays = [ (final: prev: { OVMF = prev.OVMF-secureBoot; }) ]; }
```
However I got an infinity recursion:
```
error: infinite recursion encountered

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/pkgs/top-level/all-packages.nix:19570:21:

        19569|
        19570|   vmfs-tools = callPackage ../tools/filesystems/vmfs-tools { };
             |                     ^
        19571|
(use '--show-trace' to show detailed location information)
```
With `--show-trace`:
```
error: infinite recursion encountered

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/pkgs/top-level/all-packages.nix:19570:21:

        19569|
        19570|   vmfs-tools = callPackage ../tools/filesystems/vmfs-tools { };
             |                     ^
        19571|

       … while evaluating the attribute 'OVMF-secureBoot'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/pkgs/top-level/all-packages.nix:19570:3:

        19569|
        19570|   vmfs-tools = callPackage ../tools/filesystems/vmfs-tools { };
             |   ^
        19571|

       … while evaluating the attribute 'OVMF.fd'

       at /nix/store/1cq6yq7736jkwvlz1s8psjbk7xi8hdji-source/overlays/default.nix:33:7:

           32|       open-browser = prev.callPackage ../packages/open-browser { };
           33|       OVMF = final.OVMF-secureBoot;
             |       ^
           34|

       … while evaluating 'optionalString'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/strings.nix:202:5:

          201|     # String to return if condition is true
          202|     string: if cond then string else "";
             |     ^
          203|

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/nixos/modules/virtualisation/libvirtd.nix:208:11:

          207|
          208|         ${optionalString cfg.qemuOvmf ''
             |           ^
          209|           ln -s --force ${pkgs.OVMF.fd}/FV/OVMF_CODE.fd /run/${dirName}/nix-ovmf/

       … while evaluating the attribute 'value'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:392:44:

          391|       defnsByName' = byName "config" (module: value:
          392|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          393|         ) configs;

       … while evaluating 'dischargeProperties'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:609:25:

          608|   */
          609|   dischargeProperties = def:
             |                         ^
          610|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:538:137:

          537|         defs' = concatMap (m:
          538|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          539|         ) defs;

       … while evaluating definitions from `/nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/nixos/modules/virtualisation/libvirtd.nix':

       … while evaluating anonymous lambda

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:537:28:

          536|         # Process mkMerge and mkIf properties.
          537|         defs' = concatMap (m:
             |                            ^
          538|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:537:17:

          536|         # Process mkMerge and mkIf properties.
          537|         defs' = concatMap (m:
             |                 ^
          538|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:650:7:

          649|     in {
          650|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          651|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:551:9:

          550|       in {
          551|         values = defs''';
             |         ^
          552|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'mergedValue'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:557:5:

          556|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          557|     mergedValue =
             |     ^
          558|       if isDefined then

       … while evaluating the option `systemd.services.libvirtd-config.script':

       … while evaluating the attribute 'value'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:525:9:

          524|     in warnDeprecation opt //
          525|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          526|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:140:72:

          139|           # For definitions that have an associated option
          140|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          141|

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/attrsets.nix:301:20:

          300|               then recurse (path ++ [name]) value
          301|               else f (path ++ [name]) value;
             |                    ^
          302|         in mapAttrs g set;

       … while evaluating 'g'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/attrsets.nix:298:19:

          297|           g =
          298|             name: value:
             |                   ^
          299|             if isAttrs value && cond value

       … from call site

       … while evaluating the attribute 'condition'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:693:14:

          692|     { _type = "if";
          693|       inherit condition content;
             |              ^
          694|     };

       … while evaluating the attribute 'condition'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:693:14:

          692|     { _type = "if";
          693|       inherit condition content;
             |              ^
          694|     };

       … while evaluating 'dischargeProperties'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:609:25:

          608|   */
          609|   dischargeProperties = def:
             |                         ^
          610|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:538:137:

          537|         defs' = concatMap (m:
          538|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          539|         ) defs;

       … while evaluating definitions from `/nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating anonymous lambda

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:537:28:

          536|         # Process mkMerge and mkIf properties.
          537|         defs' = concatMap (m:
             |                            ^
          538|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:537:17:

          536|         # Process mkMerge and mkIf properties.
          537|         defs' = concatMap (m:
             |                 ^
          538|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:650:7:

          649|     in {
          650|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          651|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:551:9:

          550|       in {
          551|         values = defs''';
             |         ^
          552|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'mergedValue'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:557:5:

          556|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          557|     mergedValue =
             |     ^
          558|       if isDefined then

       … while evaluating the option `systemd.services.libvirtd-config.serviceConfig':

       … while evaluating the attribute 'value'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:525:9:

          524|     in warnDeprecation opt //
          525|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          526|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:140:72:

          139|           # For definitions that have an associated option
          140|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          141|

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/attrsets.nix:301:20:

          300|               then recurse (path ++ [name]) value
          301|               else f (path ++ [name]) value;
             |                    ^
          302|         in mapAttrs g set;

       … while evaluating 'g'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/attrsets.nix:298:19:

          297|           g =
          298|             name: value:
             |                   ^
          299|             if isAttrs value && cond value

       … from call site

       … while evaluating 'optional'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/lists.nix:254:20:

          253|   */
          254|   optional = cond: elem: if cond then [elem] else [];
             |                    ^
          255|

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/nixos/modules/system/boot/systemd.nix:912:16:

          911|             concatLists [
          912|               (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                ^
          913|                 "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while evaluating anonymous lambda

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/nixos/modules/system/boot/systemd.nix:905:16:

          904|       mapAttrsToList
          905|         (name: service:
             |                ^
          906|           let

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/attrsets.nix:256:16:

          255|   mapAttrsToList = f: attrs:
          256|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          257|

       … while evaluating anonymous lambda

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/attrsets.nix:256:10:

          255|   mapAttrsToList = f: attrs:
          256|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          257|

       … from call site

       … while evaluating the attribute 'value'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:392:44:

          391|       defnsByName' = byName "config" (module: value:
          392|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          393|         ) configs;

       … while evaluating 'dischargeProperties'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:609:25:

          608|   */
          609|   dischargeProperties = def:
             |                         ^
          610|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:538:137:

          537|         defs' = concatMap (m:
          538|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          539|         ) defs;

       … while evaluating definitions from `/nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating anonymous lambda

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:537:28:

          536|         # Process mkMerge and mkIf properties.
          537|         defs' = concatMap (m:
             |                            ^
          538|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:537:17:

          536|         # Process mkMerge and mkIf properties.
          537|         defs' = concatMap (m:
             |                 ^
          538|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:650:7:

          649|     in {
          650|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          651|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:551:9:

          550|       in {
          551|         values = defs''';
             |         ^
          552|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'mergedValue'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:557:5:

          556|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          557|     mergedValue =
             |     ^
          558|       if isDefined then

       … while evaluating the option `warnings':

       … while evaluating the attribute 'value'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:525:9:

          524|     in warnDeprecation opt //
          525|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          526|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/modules.nix:140:72:

          139|           # For definitions that have an associated option
          140|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          141|

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/attrsets.nix:301:20:

          300|               then recurse (path ++ [name]) value
          301|               else f (path ++ [name]) value;
             |                    ^
          302|         in mapAttrs g set;

       … while evaluating 'g'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/attrsets.nix:298:19:

          297|           g =
          298|             name: value:
             |                   ^
          299|             if isAttrs value && cond value

       … from call site

       … while evaluating 'fold''

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/lists.nix:55:15:

           54|       len = length list;
           55|       fold' = n:
             |               ^
           56|         if n == len

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/lists.nix:59:8:

           58|         else op (elemAt list n) (fold' (n + 1));
           59|     in fold' 0;
             |        ^
           60|

       … while evaluating 'foldr'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/lists.nix:52:20:

           51|   */
           52|   foldr = op: nul: list:
             |                    ^
           53|     let

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/trivial.nix:314:33:

          313|   ## Function annotations
          314|
             |                                 ^
          315|   /* Add metadata about expected function arguments to a function.

       … while evaluating 'showWarnings'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/trivial.nix:314:28:

          313|   ## Function annotations
          314|
             |                            ^
          315|   /* Add metadata about expected function arguments to a function.

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/nixos/modules/system/activation/top-level.nix:125:10:

          124|     then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
          125|     else showWarnings config.warnings baseSystem;
             |          ^
          126|

       … while evaluating 'fold''

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/lists.nix:55:15:

           54|       len = length list;
           55|       fold' = n:
             |               ^
           56|         if n == len

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/lists.nix:59:8:

           58|         else op (elemAt list n) (fold' (n + 1));
           59|     in fold' 0;
             |        ^
           60|

       … while evaluating 'foldr'

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/lib/lists.nix:52:20:

           51|   */
           52|   foldr = op: nul: list:
             |                    ^
           53|     let

       … from call site

       at /nix/store/p3z5pr2p8cc5idpq4kfps187ml1y1fn4-source/nixos/modules/system/activation/top-level.nix:128:12:

          127|   # Replace runtime dependencies
          128|   system = fold ({ oldDependency, newDependency }: drv:
             |            ^
          129|       pkgs.replaceDependency { inherit oldDependency newDependency drv; }
```
Edit: this works though:
```nix
# Also tried `final.OVMF-secureBoot`, same result
{ nixpkgs.overlays = [ (final: prev: { OVMF = prev.OVMF.override { secureBoot = true; }; }) ]; }
```
The reason for the infinity loop seems to be caused because the on `all-packages.nix` file we have:
```
  OVMF = callPackage ../applications/virtualization/OVMF { };
  OVMF-CSM = OVMF.override { csmSupport = true; };
  OVMF-secureBoot = OVMF.override { secureBoot = true; };
```
So `OVMF-{CSM,secureBoot}` are definined in terms of `OVMF` itself (causing the issue).
