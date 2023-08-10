From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Thu, 10 Aug 2023 19:07:26 +0000
Message-ID: <248278.c1673761114@nixpkgs.nixlore.dev>
In-Reply-To: <248278@nixpkgs.nixlore.dev>
References: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1673761114
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example backtrace with the previous `throw` from a nix-darwin configuration:

<pre>
error:
       … while calling 'g'

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `system.build':

       … from call site

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:805:59:

          804|       if isDefined then
          805|         if all (def: type.check def.value) defsFinal then type.merge loc defsFinal
             |                                                           ^
          806|         else let allInvalid = filter (def: ! type.check def.value) defsFinal;

       … while calling 'merge'

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/types.nix:535:20:

          534|       check = isAttrs;
          535|       merge = loc: defs:
             |                    ^
          536|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:

       … from call site

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/types.nix:536:35:

          535|       merge = loc: defs:
          536|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                   ^
          537|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while calling 'filterAttrs'

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/attrsets.nix:309:5:

          308|     # The attribute set to filter
          309|     set:
             |     ^
          310|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));

       … while calling anonymous lambda

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/attrsets.nix:310:29:

          309|     set:
          310|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                             ^
          311|

       … from call site

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/attrsets.nix:310:62:

          309|     set:
          310|     listToAttrs (concatMap (name: let v = set.${name}; in if pred name v then [(nameValuePair name v)] else []) (attrNames set));
             |                                                              ^
          311|

       … while calling anonymous lambda

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/types.nix:536:51:

          535|       merge = loc: defs:
          536|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                   ^
          537|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while calling anonymous lambda

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/types.nix:536:86:

          535|       merge = loc: defs:
          536|         mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
             |                                                                                      ^
          537|             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue

       … while calling anonymous lambda

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:783:28:

          782|         # Process mkMerge and mkIf properties.
          783|         defs' = concatMap (m:
             |                            ^
          784|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/lng0rb29r0m088w82rgp4ksp8j6xclk9-source/modules/system':

       … from call site

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:784:137:

          783|         defs' = concatMap (m:
          784|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          785|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:855:25:

          854|   */
          855|   dischargeProperties = def:
             |                         ^
          856|     if def._type or "" == "merge" then

       … from call site

         at /nix/store/lng0rb29r0m088w82rgp4ksp8j6xclk9-source/modules/system/default.nix:91:29:

           90|
           91|     system.build.toplevel = throwAssertions (showWarnings (stdenvNoCC.mkDerivation ({
             |                             ^
           92|       name = "darwin-system-${cfg.darwinLabel}";

       … while calling 'throwAssertions'

         at /nix/store/lng0rb29r0m088w82rgp4ksp8j6xclk9-source/modules/system/default.nix:13:21:

           12|
           13|   throwAssertions = res: if (failedAssertions != []) then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}" else res;
             |                     ^
           14|   showWarnings = res: fold (w: x: builtins.trace "warning: ${w}" x) res config.warnings;

       … while calling 'g'

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `assertions':

       … while calling anonymous lambda

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:783:28:

          782|         # Process mkMerge and mkIf properties.
          783|         defs' = concatMap (m:
             |                            ^
          784|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/4dknln6rsv5kbyiiymk5v1pvans0bf7k-source/nixos/common.nix':

       … from call site

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:784:137:

          783|         defs' = concatMap (m:
          784|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          785|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:855:25:

          854|   */
          855|   dischargeProperties = def:
             |                         ^
          856|     if def._type or "" == "merge" then

       … while calling 'g'

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … from call site

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/attrsets.nix:602:20:

          601|               then recurse (path ++ [name]) value
          602|               else f (path ++ [name]) value;
             |                    ^
          603|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `home-manager.users':

       … while calling anonymous lambda

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:783:28:

          782|         # Process mkMerge and mkIf properties.
          783|         defs' = concatMap (m:
             |                            ^
          784|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `<unknown-file>':

       … from call site

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:784:137:

          783|         defs' = concatMap (m:
          784|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          785|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:855:25:

          854|   */
          855|   dischargeProperties = def:
             |                         ^
          856|     if def._type or "" == "merge" then

       … while calling 'g'

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/attrsets.nix:599:19:

          598|           g =
          599|             name: value:
             |                   ^
          600|             if isAttrs value && cond value

       … while calling anonymous lambda

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:668:37:

          667|
          668|       matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
             |                                     ^
          669|

       … from call site

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:638:32:

          637|             in {
          638|               matchedOptions = evalOptionValue loc opt defns';
             |                                ^
          639|               unmatchedDefns = [];

       … while calling 'evalOptionValue'

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:739:31:

          738|      config value. */
          739|   evalOptionValue = loc: opt: defs:
             |                               ^
          740|     let

       … from call site

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:764:9:

          763|       warnDeprecation =
          764|         warnIf (opt.type.deprecationMessage != null)
             |         ^
          765|           "The type `types.${opt.type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${opt.type.deprecationMessage}";

       … while calling 'warnIf'

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/trivial.nix:357:18:

          356|   */
          357|   warnIf = cond: msg: if cond then warn msg else x: x;
             |                  ^
          358|

       … from call site

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:636:23:

          635|           if length optionDecls == length decls then
          636|             let opt = fixupOptionType loc (mergeOptionDecls loc decls);
             |                       ^
          637|             in {

       … while calling 'fixupOptionType'

         at /nix/store/sralzj4w34v4mwr0sxq417b4ys202in3-source/lib/modules.nix:916:26:

          915|   # TODO: Merge this into mergeOptionDecls
          916|   fixupOptionType = loc: opt:
             |                          ^
          917|     if opt.type.getSubModules or null == null

       error: The type `types.string` is deprecated. See https://github.com/NixOS/nixpkgs/pull/66346 for better alternative types.
</pre>
