From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: ati drivers are no longer supported by any kernel >=4.1
Date: Sat, 22 May 2021 05:36:02 +0000
Message-ID: <123972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123972
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
During system update with 'nixos-rebuild switch' getting the error `error: ati drivers are no longer supported by any kernel >=4.1`


**To Reproduce**
Steps to reproduce the behavior:
1. nix-channel --update
2. nixos-rebuild switch
```
nixos-rebuild switch
building Nix...
building the system configuration...
error: ati drivers are no longer supported by any kernel >=4.1
(use '--show-trace' to show detailed location information)
```

**Expected behavior**
System update

**Additional context**
No ati drivers installed or specified in configuration.nix Current systems is using Nvidia drivers configuration and no other changes for config was done prior to getting the error .


**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
nix-shell -p nix-info --run "nix-info -m"                                            8.7m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.21, NixOS, 20.09.4159.a7064e23973 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(root): `"home-manager-20.09, nixos-20.09.4159.a7064e23973, unstable-21.05pre291103.d42cd445dde"`
 - channels(mudrii): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

**show-trace**

```
nixos-rebuild switch --show-trace
building Nix...
building the system configuration...
error: ati drivers are no longer supported by any kernel >=4.1

       … while evaluating anonymous lambda

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/options.nix:110:23:

          109|     if defs == [] then abort "This case should never happen."
          110|     else foldl' (val: def:
             |                       ^
          111|       if def.value != val then

       … from call site

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/options.nix:110:10:

          109|     if defs == [] then abort "This case should never happen."
          110|     else foldl' (val: def:
             |          ^
          111|       if def.value != val then

       … while evaluating 'mergeEqualOption'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/options.nix:108:27:

          107|   /* "Merge" option definitions by checking that they all have the same value. */
          108|   mergeEqualOption = loc: defs:
             |                           ^
          109|     if defs == [] then abort "This case should never happen."

       … from call site

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:499:59:

          498|       if isDefined then
          499|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                                                           ^
          500|         else let firstInvalid = findFirst (def: ! type.check def.value) null defsFinal;

       … while evaluating the attribute 'mergedValue'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:497:5:

          496|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          497|     mergedValue =
             |     ^
          498|       if isDefined then

       … while evaluating 'apply'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/kernel.nix:40:15:

           39|       type = types.unspecified // { merge = mergeEqualOption; };
           40|       apply = kernelPackages: kernelPackages.extend (self: super: {
             |               ^
           41|         kernel = super.kernel.override {

       … from call site

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:458:35:

          457|       # yield a value computed from the definitions
          458|       value = if opt ? apply then opt.apply res.mergedValue else res.mergedValue;
             |                                   ^
          459|

       … while evaluating the option `boot.kernelPackages':

       … while evaluating the attribute 'value'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:465:9:

          464|     in warnDeprecation opt //
          465|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          466|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:98:72:

           97|           # For definitions that have an associated option
           98|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
           99|

       … from call site

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:279:20:

          278|               then recurse (path ++ [name]) value
          279|               else f (path ++ [name]) value;
             |                    ^
          280|         in mapAttrs g set;

       … while evaluating 'g'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:276:19:

          275|           g =
          276|             name: value:
             |                   ^
          277|             if isAttrs value && cond value

       … from call site

       … while evaluating the attribute 'boot.kernelPackages.kernel'

       … while evaluating the attribute 'content'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:633:14:

          632|     { _type = "if";
          633|       inherit condition content;
             |              ^
          634|     };

       … while evaluating 'dischargeProperties'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:549:25:

          548|   */
          549|   dischargeProperties = def:
             |                         ^
          550|     if def._type or "" == "merge" then

       … from call site

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:555:11:

          554|         if def.condition then
          555|           dischargeProperties def.content
             |           ^
          556|         else

       … while evaluating 'dischargeProperties'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:549:25:

          548|   */
          549|   dischargeProperties = def:
             |                         ^
          550|     if def._type or "" == "merge" then

       … from call site

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:478:137:

          477|         defs' = concatMap (m:
          478|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          479|         ) defs;

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/kernel.nix':

       … while evaluating anonymous lambda

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:477:28:

          476|         # Process mkMerge and mkIf properties.
          477|         defs' = concatMap (m:
             |                            ^
          478|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:477:17:

          476|         # Process mkMerge and mkIf properties.
          477|         defs' = concatMap (m:
             |                 ^
          478|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:590:7:

          589|     in {
          590|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          591|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:491:9:

          490|       in {
          491|         values = defs''';
             |         ^
          492|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'mergedValue'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:497:5:

          496|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          497|     mergedValue =
             |     ^
          498|       if isDefined then

       … while evaluating the option `assertions':

       … while evaluating the attribute 'value'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:465:9:

          464|     in warnDeprecation opt //
          465|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          466|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:98:72:

           97|           # For definitions that have an associated option
           98|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
           99|

       … from call site

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:279:20:

          278|               then recurse (path ++ [name]) value
          279|               else f (path ++ [name]) value;
             |                    ^
          280|         in mapAttrs g set;

       … while evaluating 'g'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:276:19:

          275|           g =
          276|             name: value:
             |                   ^
          277|             if isAttrs value && cond value

       … from call site

       … while evaluating the attribute 'assertions'

       … while evaluating 'fold''

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:55:15:

           54|       len = length list;
           55|       fold' = n:
             |               ^
           56|         if n == len

       … from call site

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:59:8:

           58|         else op (elemAt list n) (fold' (n + 1));
           59|     in fold' 0;
             |        ^
           60|

       … while evaluating 'foldr'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:52:20:

           51|   */
           52|   foldr = op: nul: list:
             |                    ^
           53|     let

       … from call site

       at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:128:12:

          127|   # Replace runtime dependencies
          128|   system = fold ({ oldDependency, newDependency }: drv:
             |            ^
          129|       pkgs.replaceDependency { inherit oldDependency newDependency drv; }

       … while evaluating the attribute 'config.system.build.toplevel'

       at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix:293:5:

          292|
          293|     system.build.toplevel = system;
             |     ^
          294|
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123972
