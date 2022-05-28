From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite recursion encountered after updating to nixpkgs with warnUndeclaredOptions
Date: Sat, 28 May 2022 21:05:00 +0000
Message-ID: <175196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175196
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After updating my NixOS system configuration flake tracking `master`, I got an infinite recursion error. I've bisected it to commit 40b6089f21590ad5a9ad4783ebfbb5a97ff63c3c (#171014).

There is a huge stack trace (see below), but I don't rightly know what it wants from me.

I have in my config the snippet

```
  nixpkgs = {
    config = {
      permittedInsecurePackages =
        tempAllow pkgs.authy "2.1.0" [ "electron-9.4.4" ];
    };
```

with 
```
  tempAllow = p: v: pa:
    lib.optionals (lib.assertMsg (p.version == v) "${p.name} is no longer at version ${v}, consider removing the tempAllow") pa;
```

which seems to trigger the issue somehow. I use this function to force myself to re-evaluate the necessity of permitting the insecure package when the dependee is updated.

@roberth Any hints on what's going on, or ideally some better error message? 

```
$ sudo nixos-rebuild build -L --show-trace
building the system configuration...
error: infinite recursion encountered

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/types.nix:461:58:

          460|         # Push down position info.
          461|         (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs);
             |                                                          ^
          462|       emptyValue = { value = {}; };

       … while evaluating the attribute 'value'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/types.nix:461:58:

          460|         # Push down position info.
          461|         (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs);
             |                                                          ^
          462|       emptyValue = { value = {}; };

       … while evaluating 'dischargeProperties'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:832:25:

          831|   */
          832|   dischargeProperties = def:
             |                         ^
          833|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:761:137:

          760|         defs' = concatMap (m:
          761|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          762|         ) defs;

       … while evaluating definitions from `/nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/nixos/modules/misc/nixpkgs.nix':

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:760:28:

          759|         # Process mkMerge and mkIf properties.
          760|         defs' = concatMap (m:
             |                            ^
          761|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:760:17:

          759|         # Process mkMerge and mkIf properties.
          760|         defs' = concatMap (m:
             |                 ^
          761|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:873:7:

          872|     in {
          873|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          874|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:774:9:

          773|       in {
          774|         values = defs''';
             |         ^
          775|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'optionalValue.value'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:792:5:

          791|
          792|     optionalValue =
             |     ^
          793|       if isDefined then { value = mergedValue; }

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/types.nix:455:29:

          454|       merge = loc: defs:
          455|         zipAttrsWith (name: defs:
             |                             ^
          456|           let merged = mergeDefinitions (loc ++ [name]) elemType defs;

       … from call site

       … while evaluating the module argument `pkgs' in ":anon-1268:anon-1":

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:494:44:

          493|       context = name: ''while evaluating the module argument `${name}' in "${key}":'';
          494|       extraArgs = builtins.mapAttrs (name: _:
             |                                            ^
          495|         builtins.addErrorContext (context name)

       … from call site

       … while evaluating 'tempAllow'

       at /nix/store/hama98dvp2mdhsm3v8h78sdcmnj8pwzv-source/configuration.nix:27:21:

           26|
           27|   tempAllow = p: v: pa:
             |                     ^
           28|     lib.optionals (lib.assertMsg (p.version == v) "${p.name} is no longer at version ${v}, consider removing the tempAllow") pa;

       … from call site

       at /nix/store/hama98dvp2mdhsm3v8h78sdcmnj8pwzv-source/configuration.nix:76:9:

           75|       permittedInsecurePackages =
           76|         tempAllow pkgs.authy "2.1.0" [ "electron-9.4.4" ];
             |         ^
           77|     };

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:518:24:

          517|     let f = attrPath:
          518|       zipAttrsWith (n: values:
             |                        ^
          519|         let here = attrPath ++ [n]; in

       … from call site

       … while evaluating the attribute 'value'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:581:44:

          580|       defnsByName' = byName "config" (module: value:
          581|           [{ inherit (module) file; inherit value; }]
             |                                            ^
          582|         ) configs;

       … while evaluating 'atDepth'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:60:17:

           59|       len = length attrPath;
           60|       atDepth = n:
             |                 ^
           61|         if n == len

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:63:39:

           62|         then value
           63|         else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                                       ^
           64|     in atDepth 0;

       … while evaluating the attribute 'value'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/types.nix:436:60:

          435|           # Push down position info.
          436|           (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs)));
             |                                                            ^
          437|       emptyValue = { value = {}; };

       … while evaluating 'dischargeProperties'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:832:25:

          831|   */
          832|   dischargeProperties = def:
             |                         ^
          833|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:761:137:

          760|         defs' = concatMap (m:
          761|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          762|         ) defs;

       … while evaluating definitions from `nixpkgs.config':

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:760:28:

          759|         # Process mkMerge and mkIf properties.
          760|         defs' = concatMap (m:
             |                            ^
          761|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:760:17:

          759|         # Process mkMerge and mkIf properties.
          760|         defs' = concatMap (m:
             |                 ^
          761|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:873:7:

          872|     in {
          873|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          874|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:774:9:

          773|       in {
          774|         values = defs''';
             |         ^
          775|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'optionalValue'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:792:5:

          791|
          792|     optionalValue =
             |     ^
          793|       if isDefined then { value = mergedValue; }

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/types.nix:432:86:

          431|       merge = loc: defs:
          432|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                                                      ^
          433|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/types.nix:432:51:

          431|       merge = loc: defs:
          432|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                   ^
          433|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:225:62:

          224|   filterAttrs = pred: set:
          225|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                                                              ^
          226|

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:225:29:

          224|   filterAttrs = pred: set:
          225|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                             ^
          226|

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:225:18:

          224|   filterAttrs = pred: set:
          225|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                  ^
          226|

       … while evaluating 'filterAttrs'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:224:23:

          223|   */
          224|   filterAttrs = pred: set:
             |                       ^
          225|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/types.nix:432:35:

          431|       merge = loc: defs:
          432|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                   ^
          433|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while evaluating 'merge'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/types.nix:431:20:

          430|       check = isAttrs;
          431|       merge = loc: defs:
             |                    ^
          432|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/top-level/config.nix:134:17:

          133|       merge = loc: defs:
          134|         let r = t.merge loc defs;
             |                 ^
          135|         in r // { _undeclared = r; };

       … while evaluating 'merge'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/top-level/config.nix:133:20:

          132|     in t // {
          133|       merge = loc: defs:
             |                    ^
          134|         let r = t.merge loc defs;

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:306:18:

          305|             in if defs == [] then {}
          306|             else declaredConfig._module.freeformType.merge prefix defs;
             |                  ^
          307|

       … while evaluating 'recursiveUpdateUntil'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:516:37:

          515|      */
          516|   recursiveUpdateUntil = pred: lhs: rhs:
             |                                     ^
          517|     let f = attrPath:

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:312:16:

          311|           # paths, meaning recursiveUpdate will never override any value
          312|           else recursiveUpdate freeformConfig declaredConfig;
             |                ^
          313|

       … while evaluating the attribute 'config.warnings'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:363:9:

          362|         options = checked options;
          363|         config = checked (removeAttrs config [ "_module" ]);
             |         ^
          364|         _module = checked (config._module);

       … while evaluating 'fold''

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/lists.nix:56:15:

           55|       len = length list;
           56|       fold' = n:
             |               ^
           57|         if n == len

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/lists.nix:60:8:

           59|         else op (elemAt list n) (fold' (n + 1));
           60|     in fold' 0;
             |        ^
           61|

       … while evaluating 'foldr'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/lists.nix:53:20:

           52|   */
           53|   foldr = op: nul: list:
             |                    ^
           54|     let

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/trivial.nix:407:33:

          406|
          407|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          408|

       … while evaluating 'showWarnings'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/trivial.nix:407:28:

          406|
          407|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          408|

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/top-level/default.nix:88:12:

           87|   # take all the rest as-is
           88|   config = lib.showWarnings configEval.config.warnings configEval.config;
             |            ^
           89|

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/stdenv/default.nix:7:1:

            6|
            7| { # Args just for stdenvs' usage
             | ^
            8|   lib

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/top-level/default.nix:125:12:

          124|
          125|   stages = stdenvStages {
             |            ^
          126|     inherit lib localSystem crossSystem config overlays crossOverlays;

       … while evaluating 'reverseList'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/lists.nix:394:17:

          393|   */
          394|   reverseList = xs:
             |                 ^
          395|     let l = length xs; in genList (n: elemAt xs (l - n - 1)) l;

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/stdenv/booter.nix:85:6:

           84|       // (stageFun prevStage))
           85|     (lib.lists.reverseList stageFuns);
             |      ^
           86|

       … while evaluating 'imap1'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/lists.nix:117:14:

          116|   */
          117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |              ^
          118|

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/stdenv/booter.nix:78:30:

           77|   # isn't already set.
           78|   withAllowCustomOverrides = lib.lists.imap1
             |                              ^
           79|     (index: stageFun: prevStage:

       … while evaluating 'go'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/stdenv/booter.nix:63:18:

           62|       len = builtins.length list;
           63|       go = pred: n:
             |                  ^
           64|         if n == len

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/stdenv/booter.nix:72:13:

           71|       lapp = lnul cur;
           72|       cur = go lapp 0;
             |             ^
           73|     in cur;

       … while evaluating 'dfold'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/stdenv/booter.nix:60:27:

           59|   */
           60|   dfold = op: lnul: rnul: list:
             |                           ^
           61|     let

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/stdenv/booter.nix:142:4:

          141|
          142| in dfold folder postStage (_: {}) withAllowCustomOverrides
             |    ^

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/stdenv/booter.nix:42:1:

           41| # other words, this does a foldr not foldl.
           42| stageFuns: let
             | ^
           43|

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/top-level/default.nix:129:10:

          128|
          129|   pkgs = boot stages;
             |          ^
          130|

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/top-level/default.nix:58:108:

           57|     throwIfNot (lib.isList crossOverlays) "The crossOverlays argument to nixpkgs must be a list."
           58|     lib.foldr (x: throwIfNot (lib.isFunction x) "All crossOverlays passed to nixpkgs must be functions.") (r: r) crossOverlays
             |                                                                                                            ^
           59|     ;

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/top-level/default.nix:131:4:

          130|
          131| in checked pkgs
             |    ^

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/top-level/default.nix:19:1:

           18|
           19| { # The system packages will be built on. See the manual for the
             | ^
           20|   # subtle division of labor between these two `*System`s and the three

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/top-level/impure.nix:82:1:

           81|
           82| import ./. (builtins.removeAttrs args [ "system" ] // {
             | ^
           83|   inherit config overlays localSystem;

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/pkgs/top-level/impure.nix:14:1:

           13|
           14| { # We put legacy `system` into `localSystem`, if `localSystem` was not passed.
             | ^
           15|   # If neither is passed, assume we are building packages on the current

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/nixos/modules/misc/nixpkgs.nix:58:17:

           57|
           58|   defaultPkgs = import ../../.. {
             |                 ^
           59|     inherit (cfg) config overlays localSystem crossSystem;

       … while evaluating the attribute 'value'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/types.nix:461:58:

          460|         # Push down position info.
          461|         (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs);
             |                                                          ^
          462|       emptyValue = { value = {}; };

       … while evaluating 'dischargeProperties'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:832:25:

          831|   */
          832|   dischargeProperties = def:
             |                         ^
          833|     if def._type or "" == "merge" then

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:761:137:

          760|         defs' = concatMap (m:
          761|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          762|         ) defs;

       … while evaluating definitions from `/nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/nixos/modules/misc/nixpkgs.nix':

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:760:28:

          759|         # Process mkMerge and mkIf properties.
          760|         defs' = concatMap (m:
             |                            ^
          761|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:760:17:

          759|         # Process mkMerge and mkIf properties.
          760|         defs' = concatMap (m:
             |                 ^
          761|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating the attribute 'values'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:873:7:

          872|     in {
          873|       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
             |       ^
          874|       inherit highestPrio;

       … while evaluating the attribute 'values'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:774:9:

          773|       in {
          774|         values = defs''';
             |         ^
          775|         inherit (defs'') highestPrio;

       … while evaluating the attribute 'optionalValue.value'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:792:5:

          791|
          792|     optionalValue =
             |     ^
          793|       if isDefined then { value = mergedValue; }

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/types.nix:455:29:

          454|       merge = loc: defs:
          455|         zipAttrsWith (name: defs:
             |                             ^
          456|           let merged = mergeDefinitions (loc ++ [name]) elemType defs;

       … from call site

       … while evaluating the module argument `pkgs' in "/nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/nixos/modules/services/hardware/bluetooth.nix":

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:494:44:

          493|       context = name: ''while evaluating the module argument `${name}' in "${key}":'';
          494|       extraArgs = builtins.mapAttrs (name: _:
             |                                            ^
          495|         builtins.addErrorContext (context name)

       … from call site

       … while evaluating the attribute 'type.getSubModules'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/nixos/modules/services/hardware/bluetooth.nix:71:9:

           70|       settings = mkOption {
           71|         type = cfgFmt.type;
             |         ^
           72|         default = { };

       … while evaluating 'fixupOptionType'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:893:26:

          892|   # TODO: Merge this into mergeOptionDecls
          893|   fixupOptionType = loc: opt:
             |                          ^
          894|     if opt.type.getSubModules or null == null

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:609:23:

          608|           if length optionDecls == length decls then
          609|             let opt = fixupOptionType loc (mergeOptionDecls loc decls);
             |                       ^
          610|             in {

       … while evaluating 'warnIf'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/trivial.nix:350:18:

          349|   */
          350|   warnIf = cond: msg: if cond then warn msg else x: x;
             |                  ^
          351|

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:742:9:

          741|       warnDeprecation =
          742|         warnIf (opt.type.deprecationMessage != null)
             |         ^
          743|           "The type `types.${opt.type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${opt.type.deprecationMessage}";

       … while evaluating 'evalOptionValue'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:717:31:

          716|      config value. */
          717|   evalOptionValue = loc: opt: defs:
             |                               ^
          718|     let

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:611:32:

          610|             in {
          611|               matchedOptions = evalOptionValue loc opt defns';
             |                                ^
          612|               unmatchedDefns = [];

       … while evaluating the attribute 'matchedOptions'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:611:15:

          610|             in {
          611|               matchedOptions = evalOptionValue loc opt defns';
             |               ^
          612|               unmatchedDefns = [];

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:642:37:

          641|
          642|       matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
             |                                     ^
          643|

       … from call site

       … while evaluating 'attrByPath'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:24:35:

           23|   */
           24|   attrByPath = attrPath: default: e:
             |                                   ^
           25|     let attr = head attrPath;

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:29:12:

           28|       else if e ? ${attr}
           29|       then attrByPath (tail attrPath) default e.${attr}
             |            ^
           30|       else default;

       … while evaluating 'attrByPath'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:24:35:

           23|   */
           24|   attrByPath = attrPath: default: e:
             |                                   ^
           25|     let attr = head attrPath;

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:29:12:

           28|       else if e ? ${attr}
           29|       then attrByPath (tail attrPath) default e.${attr}
             |            ^
           30|       else default;

       … while evaluating 'attrByPath'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:24:35:

           23|   */
           24|   attrByPath = attrPath: default: e:
             |                                   ^
           25|     let attr = head attrPath;

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:29:12:

           28|       else if e ? ${attr}
           29|       then attrByPath (tail attrPath) default e.${attr}
             |            ^
           30|       else default;

       … while evaluating 'attrByPath'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:24:35:

           23|   */
           24|   attrByPath = attrPath: default: e:
             |                                   ^
           25|     let attr = head attrPath;

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:1160:26:

         1159|         (abort "Renaming error: option `${showOption to}' does not exist.");
         1160|       toType = let opt = attrByPath to {} options; in opt.type or (types.submodule {});
             |                          ^
         1161|     in

       … while evaluating 'optionalAttrs'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:453:25:

          452|   */
          453|   optionalAttrs = cond: as: if cond then as else {};
             |                         ^
          454|

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:1167:12:

         1166|         apply = x: use (toOf config);
         1167|       } // optionalAttrs (toType != null) {
             |            ^
         1168|         type = toType;

       … while evaluating 'atDepth'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:60:17:

           59|       len = length attrPath;
           60|       atDepth = n:
             |                 ^
           61|         if n == len

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:63:39:

           62|         then value
           63|         else { ${elemAt attrPath n} = atDepth (n + 1); };
             |                                       ^
           64|     in atDepth 0;

       … while evaluating the attribute 'options'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:573:38:

          572|       declsByName = byName "options" (module: option:
          573|           [{ inherit (module) _file; options = option; }]
             |                                      ^
          574|         ) options;

       … while evaluating 'isType'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/types.nix:71:18:

           70| rec {
           71|   isType = type: x: (x._type or "") == type;
             |                  ^
           72|

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:606:36:

          605|           defns' = defnsByName'.${name} or [];
          606|           optionDecls = filter (m: isOption m.options) decls;
             |                                    ^
          607|         in

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:606:33:

          605|           defns' = defnsByName'.${name} or [];
          606|           optionDecls = filter (m: isOption m.options) decls;
             |                                 ^
          607|         in

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:600:39:

          599|
          600|       resultsByName = mapAttrs (name: decls:
             |                                       ^
          601|         # We're descending into attribute ‘name’.

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:647:22:

          646|         # Propagate all unmatched definitions from nested option sets
          647|         mapAttrs (n: v: v.unmatchedDefns) resultsByName
             |                      ^
          648|         # Plus the definitions for the current prefix that don't have a matching option

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:661:46:

          660|         else
          661|           concatLists (mapAttrsToList (name: defs:
             |                                              ^
          662|             map (def: def // {

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:356:16:

          355|   mapAttrsToList = f: attrs:
          356|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          357|

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:356:10:

          355|   mapAttrsToList = f: attrs:
          356|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          357|

       … from call site

       … while evaluating the attribute 'unmatchedDefns'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:654:7:

          653|       # Transforms unmatchedDefnsByName into a list of definitions
          654|       unmatchedDefns =
             |       ^
          655|         if configs == []

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:647:22:

          646|         # Propagate all unmatched definitions from nested option sets
          647|         mapAttrs (n: v: v.unmatchedDefns) resultsByName
             |                      ^
          648|         # Plus the definitions for the current prefix that don't have a matching option

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:661:46:

          660|         else
          661|           concatLists (mapAttrsToList (name: defs:
             |                                              ^
          662|             map (def: def // {

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:356:16:

          355|   mapAttrsToList = f: attrs:
          356|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          357|

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:356:10:

          355|   mapAttrsToList = f: attrs:
          356|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          357|

       … from call site

       … while evaluating the attribute 'unmatchedDefns'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:654:7:

          653|       # Transforms unmatchedDefnsByName into a list of definitions
          654|       unmatchedDefns =
             |       ^
          655|         if configs == []

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:647:22:

          646|         # Propagate all unmatched definitions from nested option sets
          647|         mapAttrs (n: v: v.unmatchedDefns) resultsByName
             |                      ^
          648|         # Plus the definitions for the current prefix that don't have a matching option

       … from call site

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:661:46:

          660|         else
          661|           concatLists (mapAttrsToList (name: defs:
             |                                              ^
          662|             map (def: def // {

       … from call site

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:356:16:

          355|   mapAttrsToList = f: attrs:
          356|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          357|

       … while evaluating anonymous lambda

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/attrsets.nix:356:10:

          355|   mapAttrsToList = f: attrs:
          356|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          357|

       … from call site

       … while evaluating the attribute 'unmatchedDefns'

       at /nix/store/q4r76vaxa35w8hf9z9r99wzg8dfn9xh0-source/lib/modules.nix:654:7:

          653|       # Transforms unmatchedDefnsByName into a list of definitions
          654|       unmatchedDefns =
             |       ^
          655|         if configs == []
```

### Expected behavior

System should either build, or I should get a clear error message.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.9, NixOS, 22.11 (Raccoon), 22.11.20220524.d733084`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220512_d354fc3`
 - channels(frijters): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175196
