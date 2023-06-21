From: "cs-t1" <cs-t1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud: can't upgrade to NC27 with extraApps
Date: Wed, 21 Jun 2023 15:21:14 +0000
Message-ID: <239011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239011
X-GitHub-Login: cs-t1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Out-of-bounds list index `at «none»:0: (source not available)` when upgrading from Nextcloud 26 to 27.

### Steps To Reproduce
Steps to reproduce the behavior:
- Change Nextcloud.package version from 26 to 27 and change extraApps versions

### Expected behavior
Compilable expression.

### Screenshots

entire stack trace:
```console
error:
       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:780:24:

          779|     let f = attrPath:
          780|       zipAttrsWith (n: values:
             |                        ^
          781|         let here = attrPath ++ [n]; in

       … while calling 'g'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the option `system.build.toplevel':

       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:774:28:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                            ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/nixos/modules/system/activation/top-level.nix':

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:775:137:

          774|         defs' = concatMap (m:
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          776|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/nixos/modules/system/activation/top-level.nix:131:12:

          130|   # Replace runtime dependencies
          131|   system = foldr ({ oldDependency, newDependency }: drv:
             |            ^
          132|       pkgs.replaceDependency { inherit oldDependency newDependency drv; }

       … while calling 'foldr'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/lists.nix:53:20:

           52|   */
           53|   foldr = op: nul: list:
             |                    ^
           54|     let

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/lists.nix:60:8:

           59|         else op (elemAt list n) (fold' (n + 1));
           60|     in fold' 0;
             |        ^
           61|

       … while calling 'fold''

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/lists.nix:56:15:

           55|       len = length list;
           56|       fold' = n:
             |               ^
           57|         if n == len

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/nixos/modules/system/activation/top-level.nix:128:10:

          127|     then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
          128|     else showWarnings config.warnings baseSystem;
             |          ^
          129|

       … while calling 'showWarnings'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/trivial.nix:414:28:

          413|
          414|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          415|

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/trivial.nix:414:33:

          413|
          414|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          415|

       … while calling 'foldr'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/lists.nix:53:20:

           52|   */
           53|   foldr = op: nul: list:
             |                    ^
           54|     let

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/lists.nix:60:8:

           59|         else op (elemAt list n) (fold' (n + 1));
           60|     in fold' 0;
             |        ^
           61|

       … while calling 'fold''

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/lists.nix:56:15:

           55|       len = length list;
           56|       fold' = n:
             |               ^
           57|         if n == len

       … while calling 'g'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the option `warnings':

       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:774:28:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                            ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/nixos/modules/system/boot/systemd.nix':

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:775:137:

          774|         defs' = concatMap (m:
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          776|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:543:10:

          542|     attrs:
          543|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          544|

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:543:16:

          542|     attrs:
          543|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          544|

       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/nixos/modules/system/boot/systemd.nix:422:16:

          421|       mapAttrsToList
          422|         (name: service:
             |                ^
          423|           let

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/nixos/modules/system/boot/systemd.nix:429:16:

          428|             concatLists [
          429|               (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                ^
          430|                 "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while calling 'optional'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/lists.nix:285:20:

          284|   */
          285|   optional = cond: elem: if cond then [elem] else [];
             |                    ^
          286|

       … while calling 'g'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the option `systemd.services.nextcloud-setup.serviceConfig':

       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:774:28:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                            ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/nixos/modules/system/boot/systemd.nix':

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:775:137:

          774|         defs' = concatMap (m:
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          776|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … while calling 'g'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:248:72:

          247|           # For definitions that have an associated option
          248|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          249|

       … while evaluating the option `systemd.services.nextcloud-setup.script':

       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:774:28:

          773|         # Process mkMerge and mkIf properties.
          774|         defs' = concatMap (m:
             |                            ^
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/nixos/modules/services/web-apps/nextcloud.nix':

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:775:137:

          774|         defs' = concatMap (m:
          775|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          776|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/modules.nix:846:25:

          845|   */
          846|   dischargeProperties = def:
             |                         ^
          847|     if def._type or "" == "merge" then

       … while evaluating derivation 'nix-apps'
         whose name attribute is located at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'buildCommand' of derivation 'nix-apps'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/pkgs/build-support/trivial-builders/default.nix:87:14:

           86|       enableParallelBuilding = true;
           87|       inherit buildCommand name;
             |              ^
           88|       passAsFile = [ "buildCommand" ]

       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:543:10:

          542|     attrs:
          543|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          544|

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/attrsets.nix:543:16:

          542|     attrs:
          543|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          544|

       … while calling anonymous lambda

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/pkgs/build-support/trivial-builders/default.nix:567:46:

          566|
          567|     linkCommands = lib.mapAttrsToList (name: path: ''
             |                                              ^
          568|       mkdir -p "$(dirname ${lib.escapeShellArg "${name}"})"

       … from call site

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/pkgs/build-support/trivial-builders/default.nix:569:15:

          568|       mkdir -p "$(dirname ${lib.escapeShellArg "${name}"})"
          569|       ln -s ${lib.escapeShellArg "${path}"} ${lib.escapeShellArg "${name}"}
             |               ^
          570|     '') entries';

       … while calling 'escapeShellArg'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/lib/strings.nix:427:20:

          426|   */
          427|   escapeShellArg = arg: "'${replaceStrings ["'"] ["'\\''"] (toString arg)}'";
             |                    ^
          428|

       … while evaluating derivation 'source-patched'
         whose name attribute is located at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'src' of derivation 'source-patched'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/pkgs/build-support/trivial-builders/default.nix:882:14:

          881|     }: stdenvNoCC.mkDerivation {
          882|       inherit name src patches postPatch;
             |              ^
          883|       preferLocalBuild = true;

       … while evaluating derivation 'source'
         whose name attribute is located at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/pkgs/stdenv/generic/make-derivation.nix:303:7

       … while evaluating attribute 'postFetch' of derivation 'source'

         at /nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source/pkgs/build-support/fetchurl/default.nix:173:10:

          172|   curlOptsList = lib.escapeShellArgs curlOptsList;
          173|   inherit showURLs mirrorsFile postFetch downloadToTemp executable;
             |          ^
          174|

       error: list index 0 is out of bounds

       at «none»:0: (source not available)

```
### Additional context
Here's my NC expression
```nix
{
  services.nextcloud = {
    enable = true;
    hostName = fqdn;
    database.createLocally = true;
    package = pkgs.nextcloud27;
    https = true;
    enableBrokenCiphersForSSE = false;
    extraApps = {
      inherit (pkgs.nextcloud27Packages.apps)
        news
        contacts
        calendar
        tasks
        cospend
        forms
        polls
        ;
    };
    extraAppsEnable = true;
    config = {
      dbtype = "pgsql";
      dbuser = "nextcloud";
      adminpassFile = toString config.age.secrets.nextcloud-admin.path;
      adminuser = "nxt";
    };
  };
}
```
I had to manually remove some `extraApps` which Nix would tell me don't exist for NC27.

Furthermore, entirely removing `extraApps` solves the issue.

### Notify maintainers

@RaitoBezarius @Ma27

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.33, NixOS, 23.11 (Tapir), 23.11.20230617.04af42f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/nix/store/vby8c3909sglr03fxkclkly29vs49ncy-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239011
