From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Seafile 10
Date: Mon, 25 Dec 2023 18:48:15 +0000
Message-ID: <249523.c1869083549@nixpkgs.nixlore.dev>
In-Reply-To: <249523@nixpkgs.nixlore.dev>
References: <249523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249523#issuecomment-1869083549
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to test this pr, but I just got some errors. I added this to my config:
```nix
let                                                                                                                                                                                                                 
  pkgsReview = builtins.fetchTarball {                                                                                                                                                                              
    url = "https://github.com/greizgh/nixpkgs/archive/seafile-10.tar.gz";                                                                                                                                           
  };                                                                                                                                                                                                                
in                                                                                                                                                                                                                  
{
  disabledModules = [ "services/networking/seafile.nix" ];                                                                                                                                                          
                                                                                                                                                                                                                    
  imports = [                                                                                                                                                                                                       
    (import "${pkgsReview}/nixos/modules/services/networking/seafile.nix")                                                                                                                                          
  ];                                                                                                                                                                                                                
                                                                                                                                                                                                                    
  nixpkgs.overlays = [                                                                                                                                                                                              
    (self: super: {                                                                                                                                                                                                 
      inherit (pkgsReview) seafile;                                                                                                                                                                                 
      inherit (pkgsReview) seahub;                                                                                                                                                                                  
    })                                                                                                                                                                                                              
  ];

...
```

And I got this error:
```console
 ~> sudo nixos-rebuild switch --show-trace
building Nix...
building the system configuration...
error:
       … while calling anonymous lambda

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/attrsets.nix:918:24:

          917|     let f = attrPath:
          918|       zipAttrsWith (n: values:
             |                        ^
          919|         let here = attrPath ++ [n]; in

       … while calling 'g'

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/attrsets.nix:701:19:

          700|           g =
          701|             name: value:
             |                   ^
          702|             if isAttrs value && cond value

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/attrsets.nix:704:20:

          703|               then recurse (path ++ [name]) value
          704|               else f (path ++ [name]) value;
             |                    ^
          705|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `system.build.toplevel':

       … while calling anonymous lambda

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:822:28:

          821|         # Process mkMerge and mkIf properties.
          822|         defs' = concatMap (m:
             |                            ^
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/nixos/modules/system/activation/top-level.nix':

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:823:137:

          822|         defs' = concatMap (m:
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          824|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:894:25:

          893|   */
          894|   dischargeProperties = def:
             |                         ^
          895|     if def._type or "" == "merge" then

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/nixos/modules/system/activation/top-level.nix:71:12:

           70|   # Replace runtime dependencies
           71|   system = foldr ({ oldDependency, newDependency }: drv:
             |            ^
           72|       pkgs.replaceDependency { inherit oldDependency newDependency drv; }

       … while calling 'foldr'

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/lists.nix:53:20:

           52|   */
           53|   foldr = op: nul: list:
             |                    ^
           54|     let

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/lists.nix:60:8:

           59|         else op (elemAt list n) (fold' (n + 1));
           60|     in fold' 0;
             |        ^
           61|

       … while calling 'fold''

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/lists.nix:56:15:

           55|       len = length list;
           56|       fold' = n:
             |               ^
           57|         if n == len

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/nixos/modules/system/activation/top-level.nix:68:10:

           67|     then throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
           68|     else showWarnings config.warnings baseSystem;
             |          ^
           69|

       … while calling 'showWarnings'

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/trivial.nix:414:28:

          413|
          414|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                            ^
          415|

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/trivial.nix:414:33:

          413|
          414|   showWarnings = warnings: res: lib.foldr (w: x: warn w x) res warnings;
             |                                 ^
          415|

       … while calling 'foldr'

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/lists.nix:53:20:

           52|   */
           53|   foldr = op: nul: list:
             |                    ^
           54|     let

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/lists.nix:60:8:

           59|         else op (elemAt list n) (fold' (n + 1));
           60|     in fold' 0;
             |        ^
           61|

       … while calling 'fold''

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/lists.nix:56:15:

           55|       len = length list;
           56|       fold' = n:
             |               ^
           57|         if n == len

       … while calling 'g'

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/attrsets.nix:701:19:

          700|           g =
          701|             name: value:
             |                   ^
          702|             if isAttrs value && cond value

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/attrsets.nix:704:20:

          703|               then recurse (path ++ [name]) value
          704|               else f (path ++ [name]) value;
             |                    ^
          705|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `warnings':

       … while calling anonymous lambda

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:822:28:

          821|         # Process mkMerge and mkIf properties.
          822|         defs' = concatMap (m:
             |                            ^
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/nixos/modules/system/boot/systemd.nix':

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:823:137:

          822|         defs' = concatMap (m:
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          824|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:894:25:

          893|   */
          894|   dischargeProperties = def:
             |                         ^
          895|     if def._type or "" == "merge" then

       … while calling anonymous lambda

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/attrsets.nix:615:10:

          614|     attrs:
          615|     map (name: f name attrs.${name}) (attrNames attrs);
             |          ^
          616|

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/attrsets.nix:615:16:

          614|     attrs:
          615|     map (name: f name attrs.${name}) (attrNames attrs);
             |                ^
          616|

       … while calling anonymous lambda

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/nixos/modules/system/boot/systemd.nix:425:16:

          424|       mapAttrsToList
          425|         (name: service:
             |                ^
          426|           let

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/nixos/modules/system/boot/systemd.nix:432:16:

          431|             concatLists [
          432|               (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
             |                ^
          433|                 "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"

       … while calling 'optional'

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/lists.nix:359:20:

          358|   */
          359|   optional = cond: elem: if cond then [elem] else [];
             |                    ^
          360|

       … while calling 'g'

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/attrsets.nix:701:19:

          700|           g =
          701|             name: value:
             |                   ^
          702|             if isAttrs value && cond value

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/attrsets.nix:704:20:

          703|               then recurse (path ++ [name]) value
          704|               else f (path ++ [name]) value;
             |                    ^
          705|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `systemd.services.seaf-server.serviceConfig':

       … while calling anonymous lambda

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:822:28:

          821|         # Process mkMerge and mkIf properties.
          822|         defs' = concatMap (m:
             |                            ^
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/nixos/modules/system/boot/systemd.nix':

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:823:137:

          822|         defs' = concatMap (m:
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          824|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:894:25:

          893|   */
          894|   dischargeProperties = def:
             |                         ^
          895|     if def._type or "" == "merge" then

       … while calling 'g'

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/attrsets.nix:701:19:

          700|           g =
          701|             name: value:
             |                   ^
          702|             if isAttrs value && cond value

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/attrsets.nix:704:20:

          703|               then recurse (path ++ [name]) value
          704|               else f (path ++ [name]) value;
             |                    ^
          705|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:242:72:

          241|           # For definitions that have an associated option
          242|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          243|

       … while evaluating the option `systemd.services.seaf-server.preStart':

       … while calling anonymous lambda

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:822:28:

          821|         # Process mkMerge and mkIf properties.
          822|         defs' = concatMap (m:
             |                            ^
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/etc/nixos/seafile.nix':

       … from call site

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:823:137:

          822|         defs' = concatMap (m:
          823|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          824|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/dpf82iyyzzrbqgxa9ky86kxig8km8xii-nixos-23.11-small/nixos/lib/modules.nix:894:25:

          893|   */
          894|   dischargeProperties = def:
             |                         ^
          895|     if def._type or "" == "merge" then

       error: value is a string with context while a set was expected
```
