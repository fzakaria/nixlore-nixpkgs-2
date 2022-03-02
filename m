From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsed static desktop items by allowing "true" | "false"
Date: Wed, 02 Mar 2022 07:21:58 +0000
Message-ID: <162460.c1056442940@nixpkgs.nixlore.dev>
In-Reply-To: <162460@nixpkgs.nixlore.dev>
References: <162460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162460#issuecomment-1056442940
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you asked for the full (previous comment was the wrong spot)

```console
$ sudo nixos-rebuild switch --flake .#$HOSTNAME --show-trace 
building the system configuration...
warning: Git tree '$HOME/nixcfg' is dirty
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
error: Value must be a boolean or null!

       … while evaluating 'boolOrNullToString'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/build-support/make-desktopitem/default.nix:45:24:

           44|   # So, handle null values separately.
           45|   boolOrNullToString = value:
             |                        ^
           46|     if value == null then null

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/build-support/make-desktopitem/default.nix:74:18:

           73|     "Path" = path;
           74|     "Terminal" = boolOrNullToString terminal;
             |                  ^
           75|     "Actions" = renderList (builtins.attrNames actions);

       … while evaluating the attribute 'Terminal'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/build-support/make-desktopitem/default.nix:74:5:

           73|     "Path" = path;
           74|     "Terminal" = boolOrNullToString terminal;
             |     ^
           75|     "Actions" = renderList (builtins.attrNames actions);

       … while evaluating 'renderLine'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/build-support/make-desktopitem/default.nix:90:22:

           89|   # need to be escaped. There are currently none in nixpkgs though, so this is OK.
           90|   renderLine = name: value: if value != null then "${name}=${value}" else null;
             |                      ^
           91|

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:259:16:

          258|   mapAttrsToList = f: attrs:
          259|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          260|

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:259:10:

          258|   mapAttrsToList = f: attrs:
          259|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          260|

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/build-support/make-desktopitem/default.nix:97:25:

           96|       (lib.mapAttrsToList renderLine)
           97|       (builtins.filter (v: !isNull v))
             |                         ^
           98|       (builtins.concatStringsSep "\n")

       … from call site

       … while evaluating 'reverseApply'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/trivial.nix:62:27:

           61|   pipe = val: functions:
           62|     let reverseApply = x: f: f x;
             |                           ^
           63|     in builtins.foldl' reverseApply val functions;

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/trivial.nix:63:8:

           62|     let reverseApply = x: f: f x;
           63|     in builtins.foldl' reverseApply val functions;
             |        ^
           64|

       … while evaluating 'pipe'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/trivial.nix:61:15:

           60|   */
           61|   pipe = val: functions:
             |               ^
           62|     let reverseApply = x: f: f x;

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/build-support/make-desktopitem/default.nix:95:5:

           94|   renderSection = sectionName: attrs:
           95|     lib.pipe attrs [
             |     ^
           96|       (lib.mapAttrsToList renderLine)

       … while evaluating 'renderSection'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/build-support/make-desktopitem/default.nix:94:32:

           93|   # Null values are intentionally left out.
           94|   renderSection = sectionName: attrs:
             |                                ^
           95|     lib.pipe attrs [

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/build-support/make-desktopitem/default.nix:105:25:

          104|
          105|   mainSectionRendered = renderSection "Desktop Entry" mainSection;
             |                         ^
          106|

       … while evaluating the attribute 'text' of the derivation 'line-messenger-app.desktop'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'passAsFile'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/build-support/buildenv/default.nix:77:5:

           76|     # XXX: The size is somewhat arbitrary
           77|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
             |     ^
           78|   }

       … while evaluating the attribute 'passAsFile' of the derivation 'home-manager-path'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'value'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:475:44:

          474|       defnsByName' = byName "config" (module: value:
          475|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          476|         ) configs;

       … while evaluating 'dischargeProperties'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:699:25:

          698|   */
          699|   dischargeProperties = def:
             |                         ^
          700|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:628:137:

          627|         defs' = concatMap (m:
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          629|         ) defs;

       … while evaluating definitions from `/nix/store/1df131fdshngr3ydw2l98isy81rw2p4s-source/modules/misc/fontconfig.nix':

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:627:28:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                            ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:627:17:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                 ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:740:7:

          739|     in {
          740|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          741|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:641:9:

          640|       in {
          641|         values = defs''';
             |         ^
          642|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'mergedValue'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:647:5:

          646|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          647|     mergedValue =
             |     ^
          648|       if isDefined then

       … while evaluating the option `home-manager.users.toastal.xdg.configFile.fontconfig/conf.d/10-hm-fonts.conf.text':

       … while evaluating the attribute 'value'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:613:9:

          612|     in warnDeprecation opt //
          613|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          614|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:192:72:

          191|           # For definitions that have an associated option
          192|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          193|

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:304:20:

          303|               then recurse (path ++ [name]) value
          304|               else f (path ++ [name]) value;
             |                    ^
          305|         in mapAttrs g;

       … while evaluating 'g'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:301:19:

          300|           g =
          301|             name: value:
             |                   ^
          302|             if isAttrs value && cond value

       … from call site

       … while evaluating the attribute 'value'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:475:44:

          474|       defnsByName' = byName "config" (module: value:
          475|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          476|         ) configs;

       … while evaluating 'dischargeProperties'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:699:25:

          698|   */
          699|   dischargeProperties = def:
             |                         ^
          700|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:628:137:

          627|         defs' = concatMap (m:
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          629|         ) defs;

       … while evaluating definitions from `/nix/store/1df131fdshngr3ydw2l98isy81rw2p4s-source/modules/misc/xdg.nix':

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:627:28:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                            ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:627:17:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                 ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:740:7:

          739|     in {
          740|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          741|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:641:9:

          640|       in {
          641|         values = defs''';
             |         ^
          642|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'mergedValue'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:647:5:

          646|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          647|     mergedValue =
             |     ^
          648|       if isDefined then

       … while evaluating the option `home-manager.users.toastal.home.file./$HOME/.config/fontconfig/conf.d/10-hm-fonts.conf.text':

       … while evaluating the attribute 'value'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:613:9:

          612|     in warnDeprecation opt //
          613|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          614|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:192:72:

          191|           # For definitions that have an associated option
          192|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          193|

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:304:20:

          303|               then recurse (path ++ [name]) value
          304|               else f (path ++ [name]) value;
             |                    ^
          305|         in mapAttrs g;

       … while evaluating 'g'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:301:19:

          300|           g =
          301|             name: value:
             |                   ^
          302|             if isAttrs value && cond value

       … from call site

       … while evaluating the attribute 'condition'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:783:14:

          782|     { _type = "if";
          783|       inherit condition content;
             |              ^
          784|     };

       … while evaluating 'dischargeProperties'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:699:25:

          698|   */
          699|   dischargeProperties = def:
             |                         ^
          700|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:628:137:

          627|         defs' = concatMap (m:
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          629|         ) defs;

       … while evaluating definitions from `/nix/store/1df131fdshngr3ydw2l98isy81rw2p4s-source/modules/files.nix':

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:627:28:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                            ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:627:17:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                 ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:740:7:

          739|     in {
          740|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          741|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:641:9:

          640|       in {
          641|         values = defs''';
             |         ^
          642|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'mergedValue'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:647:5:

          646|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          647|     mergedValue =
             |     ^
          648|       if isDefined then

       … while evaluating the option `home-manager.users.toastal.home.file./$HOME/.config/fontconfig/conf.d/10-hm-fonts.conf.source':

       … while evaluating the attribute 'value'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:613:9:

          612|     in warnDeprecation opt //
          613|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          614|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:192:72:

          191|           # For definitions that have an associated option
          192|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          193|

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:304:20:

          303|               then recurse (path ++ [name]) value
          304|               else f (path ++ [name]) value;
             |                    ^
          305|         in mapAttrs g;

       … while evaluating 'g'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:301:19:

          300|           g =
          301|             name: value:
             |                   ^
          302|             if isAttrs value && cond value

       … from call site

       … while evaluating 'sourceStorePath'

       at /nix/store/1df131fdshngr3ydw2l98isy81rw2p4s-source/modules/files.nix:15:21:

           14|
           15|   sourceStorePath = file:
             |                     ^
           16|     let

       … from call site

       at /nix/store/1df131fdshngr3ydw2l98isy81rw2p4s-source/modules/files.nix:385:16:

          384|             escapeShellArgs [
          385|               (sourceStorePath v)
             |                ^
          386|               v.target

       … while evaluating 'escapeShellArg'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/strings.nix:318:20:

          317|   */
          318|   escapeShellArg = arg: "'${replaceStrings ["'"] ["'\\''"] (toString arg)}'";
             |                    ^
          319|

       … from call site

       … while evaluating 'concatMapStringsSep'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/strings.nix:110:5:

          109|     # List of input strings
          110|     list: concatStringsSep sep (map f list);
             |     ^
          111|

       … from call site

       at /nix/store/1df131fdshngr3ydw2l98isy81rw2p4s-source/modules/files.nix:384:13:

          383|           insertFile ${
          384|             escapeShellArgs [
             |             ^
          385|               (sourceStorePath v)

       … while evaluating anonymous lambda

       at /nix/store/1df131fdshngr3ydw2l98isy81rw2p4s-source/modules/files.nix:382:28:

          381|       '' + concatStrings (
          382|         mapAttrsToList (n: v: ''
             |                            ^
          383|           insertFile ${

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:259:16:

          258|   mapAttrsToList = f: attrs:
          259|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          260|

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:259:10:

          258|   mapAttrsToList = f: attrs:
          259|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          260|

       … from call site

       … while evaluating the attribute 'buildCommand' of the derivation 'home-manager-files'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'buildCommand' of the derivation 'home-manager-generation'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'value'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/types.nix:424:60:

          423|           # Push down position info.
          424|           (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs)));
             |                                                            ^
          425|       emptyValue = { value = {}; };

       … while evaluating 'dischargeProperties'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:699:25:

          698|   */
          699|   dischargeProperties = def:
             |                         ^
          700|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:628:137:

          627|         defs' = concatMap (m:
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          629|         ) defs;

       … while evaluating definitions from `/nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/flake.nix':

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:627:28:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                            ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:627:17:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                 ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:740:7:

          739|     in {
          740|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          741|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:641:9:

          640|       in {
          641|         values = defs''';
             |         ^
          642|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'optionalValue'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:659:5:

          658|
          659|     optionalValue =
             |     ^
          660|       if isDefined then { value = mergedValue; }

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/types.nix:420:86:

          419|       merge = loc: defs:
          420|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                                                      ^
          421|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/types.nix:420:51:

          419|       merge = loc: defs:
          420|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                   ^
          421|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:128:62:

          127|   filterAttrs = pred: set:
          128|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                                                              ^
          129|

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:128:29:

          127|   filterAttrs = pred: set:
          128|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                             ^
          129|

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:128:18:

          127|   filterAttrs = pred: set:
          128|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                  ^
          129|

       … while evaluating 'filterAttrs'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:127:23:

          126|   */
          127|   filterAttrs = pred: set:
             |                       ^
          128|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/types.nix:420:35:

          419|       merge = loc: defs:
          420|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                   ^
          421|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while evaluating 'merge'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/types.nix:419:20:

          418|       check = isAttrs;
          419|       merge = loc: defs:
             |                    ^
          420|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:649:59:

          648|       if isDefined then
          649|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                                                           ^
          650|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while evaluating the attribute 'mergedValue'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:647:5:

          646|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          647|     mergedValue =
             |     ^
          648|       if isDefined then

       … while evaluating the option `systemd.services.home-manager-toastal.serviceConfig':

       … while evaluating the attribute 'value'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:613:9:

          612|     in warnDeprecation opt //
          613|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          614|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:192:72:

          191|           # For definitions that have an associated option
          192|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          193|

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:304:20:

          303|               then recurse (path ++ [name]) value
          304|               else f (path ++ [name]) value;
             |                    ^
          305|         in mapAttrs g;

       … while evaluating 'g'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:301:19:

          300|           g =
          301|             name: value:
             |                   ^
          302|             if isAttrs value && cond value

       … from call site

       … while evaluating 'optional'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/lists.nix:254:20:

          253|   */
          254|   optional = cond: elem: if cond then [elem] else [];
             |                    ^
          255|

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/nixos/modules/system/boot/systemd.nix:916:16:

          915|             concatLists [
          916|               (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                ^
          917|                 "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/nixos/modules/system/boot/systemd.nix:909:16:

          908|       mapAttrsToList
          909|         (name: service:
             |                ^
          910|           let

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:259:16:

          258|   mapAttrsToList = f: attrs:
          259|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          260|

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:259:10:

          258|   mapAttrsToList = f: attrs:
          259|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          260|

       … from call site

       … while evaluating the attribute 'value'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:475:44:

          474|       defnsByName' = byName "config" (module: value:
          475|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          476|         ) configs;

       … while evaluating 'dischargeProperties'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:699:25:

          698|   */
          699|   dischargeProperties = def:
             |                         ^
          700|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:628:137:

          627|         defs' = concatMap (m:
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          629|         ) defs;

       … while evaluating definitions from `/nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:627:28:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                            ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:627:17:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                 ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:740:7:

          739|     in {
          740|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          741|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:641:9:

          640|       in {
          641|         values = defs''';
             |         ^
          642|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'mergedValue'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:647:5:

          646|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          647|     mergedValue =
             |     ^
          648|       if isDefined then

       … while evaluating the option `warnings':

       … while evaluating the attribute 'value'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:613:9:

          612|     in warnDeprecation opt //
          613|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          614|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:192:72:

          191|           # For definitions that have an associated option
          192|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          193|

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:304:20:

          303|               then recurse (path ++ [name]) value
          304|               else f (path ++ [name]) value;
             |                    ^
          305|         in mapAttrs g;

       … while evaluating 'g'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:301:19:

          300|           g =
          301|             name: value:
             |                   ^
          302|             if isAttrs value && cond value

       … from call site

       … while evaluating 'fold''

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/lists.nix:55:15:

           54|       len = length list;
           55|       fold' = n:
             |               ^
           56|         if n == len

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/lists.nix:59:8:

           58|         else op (elemAt list n) (fold' (n + 1));
           59|     in fold' 0;
             |        ^
           60|

       … while evaluating 'foldr'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/lists.nix:52:20:

           51|   */
           52|   foldr = op: nul: list:
             |                    ^
           53|     let

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/trivial.nix:369:33:

          368|
          369|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          370|

       … while evaluating 'showWarnings'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/trivial.nix:369:28:

          368|
          369|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          370|

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/nixos/modules/system/activation/top-level.nix:129:10:

          128|     then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
          129|     else showWarnings config.warnings baseSystem;
             |          ^
          130|

       … while evaluating 'fold''

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/lists.nix:55:15:

           54|       len = length list;
           55|       fold' = n:
             |               ^
           56|         if n == len

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/lists.nix:59:8:

           58|         else op (elemAt list n) (fold' (n + 1));
           59|     in fold' 0;
             |        ^
           60|

       … while evaluating 'foldr'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/lists.nix:52:20:

           51|   */
           52|   foldr = op: nul: list:
             |                    ^
           53|     let

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/nixos/modules/system/activation/top-level.nix:132:12:

          131|   # Replace runtime dependencies
          132|   system = foldr ({ oldDependency, newDependency }: drv:
             |            ^
          133|       pkgs.replaceDependency { inherit oldDependency newDependency drv; }

       … while evaluating the attribute 'value'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:475:44:

          474|       defnsByName' = byName "config" (module: value:
          475|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          476|         ) configs;

       … while evaluating 'dischargeProperties'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:699:25:

          698|   */
          699|   dischargeProperties = def:
             |                         ^
          700|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:628:137:

          627|         defs' = concatMap (m:
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          629|         ) defs;

       … while evaluating definitions from `/nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:627:28:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                            ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:627:17:

          626|         # Process mkMerge and mkIf properties.
          627|         defs' = concatMap (m:
             |                 ^
          628|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:740:7:

          739|     in {
          740|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          741|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:641:9:

          640|       in {
          641|         values = defs''';
             |         ^
          642|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'mergedValue'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:647:5:

          646|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          647|     mergedValue =
             |     ^
          648|       if isDefined then

       … while evaluating the option `system.build.toplevel':

       … while evaluating the attribute 'value'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:613:9:

          612|     in warnDeprecation opt //
          613|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          614|         inherit (res.defsFinal') highestPrio;

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/modules.nix:192:72:

          191|           # For definitions that have an associated option
          192|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          193|

       … from call site

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:304:20:

          303|               then recurse (path ++ [name]) value
          304|               else f (path ++ [name]) value;
             |                    ^
          305|         in mapAttrs g;

       … while evaluating 'g'

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:301:19:

          300|           g =
          301|             name: value:
             |                   ^
          302|             if isAttrs value && cond value

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/zws9qd08apnixxdi2bindsc4qsfyyqp3-source/lib/attrsets.nix:421:24:

          420|     let f = attrPath:
          421|       zipAttrsWith (n: values:
             |                        ^
          422|         let here = attrPath ++ [n]; in

       … from call site
```
