From: "utkarshgupta137" <utkarshgupta137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg(zellij): include plugins when building
Date: Mon, 01 May 2023 12:12:12 +0000
Message-ID: <197377.c1529644296@nixpkgs.nixlore.dev>
In-Reply-To: <197377@nixpkgs.nixlore.dev>
References: <197377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197377#issuecomment-1529644296
X-GitHub-Login: utkarshgupta137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I'm unable to get this working while trying to declare a new package on Apple M1: https://github.com/utkarshgupta137/nix-config/blob/zellij/pkgs/zellij.nix

I'm getting error related to i686 package being used in cargoLock. Not sure what's up:
```
error:
       … while calling the 'derivationStrict' builtin

         at //builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/pkgs/stdenv/generic/make-derivation.nix:302:7

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'

         at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/pkgs/build-support/trivial-builders.nix:87:14:

           86|       enableParallelBuilding = true;
           87|       inherit buildCommand name;
             |              ^
           88|       passAsFile = [ "buildCommand" ]

       … while evaluating derivation 'activation-script'
         whose name attribute is located at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/pkgs/stdenv/generic/make-derivation.nix:302:7

       … while evaluating attribute 'text' of derivation 'activation-script'

         at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/pkgs/build-support/trivial-builders.nix:139:16:

          138|     runCommand name
          139|       { inherit text executable checkPhase meta allowSubstitutes preferLocalBuild;
             |                ^
          140|         passAsFile = [ "text" ];

       … while calling 'mkCmd'

         at /nix/store/livg5r6s605rp02zj8wxw17kblw64k44-source/modules/home-environment.nix:659:17:

          658|       let
          659|         mkCmd = res: ''
             |                 ^
          660|             _iNote "Activating %s" "${res.name}"

       … while calling 'g'

         at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/lib/attrsets.nix:595:19:

          594|           g =
          595|             name: value:
             |                   ^
          596|             if isAttrs value && cond value

       … from call site

         at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/lib/attrsets.nix:598:20:

          597|               then recurse (path ++ [name]) value
          598|               else f (path ++ [name]) value;
             |                    ^
          599|         in mapAttrs g;

       … while calling anonymous lambda

         at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/lib/modules.nix:274:72:

          273|           # For definitions that have an associated option
          274|           declaredConfig = mapAttrsRecursiveCond (v: ! isOption v) (_: v: v.value) options;
             |                                                                        ^
          275|

       … while evaluating the option `home.activation.copyFonts.data':

       … while calling anonymous lambda

         at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/lib/modules.nix:771:28:

          770|         # Process mkMerge and mkIf properties.
          771|         defs' = concatMap (m:
             |                            ^
          772|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))

       … while evaluating definitions from `/nix/store/livg5r6s605rp02zj8wxw17kblw64k44-source/modules/targets/darwin/fonts.nix':

       … from call site

         at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/lib/modules.nix:772:137:

          771|         defs' = concatMap (m:
          772|           map (value: { inherit (m) file; inherit value; }) (builtins.addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                                                                         ^
          773|         ) defs;

       … while calling 'dischargeProperties'

         at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/lib/modules.nix:843:25:

          842|   */
          843|   dischargeProperties = def:
             |                         ^
          844|     if def._type or "" == "merge" then

       … while evaluating derivation 'home-manager-fonts'
         whose name attribute is located at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/pkgs/stdenv/generic/make-derivation.nix:302:7

       … while evaluating attribute 'passAsFile' of derivation 'home-manager-fonts'

         at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/pkgs/build-support/trivial-builders.nix:88:7:

           87|       inherit buildCommand name;
           88|       passAsFile = [ "buildCommand" ]
             |       ^
           89|         ++ (derivationArgs.passAsFile or []);

       … while evaluating derivation 'zellij-0.36.0'
         whose name attribute is located at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/pkgs/stdenv/generic/make-derivation.nix:302:7

       … while evaluating attribute 'patchPhase' of derivation 'zellij-0.36.0'

         at /nix/store/wgzx4vb7x2csfsfvwxjl0yv289q6b2sa-source/pkgs/zellij.nix:75:3:

           74|
           75|   patchPhase = ''
             |   ^
           76|     cp ${plugins.tab-bar}/bin/tab-bar.wasm assets/plugins/tab-bar.wasm

       … while evaluating derivation 'tab-bar'
         whose name attribute is located at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/pkgs/stdenv/generic/make-derivation.nix:302:7

       … while evaluating attribute 'cargoDeps' of derivation 'tab-bar'

         at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/pkgs/build-support/rust/build-rust-package/default.nix:107:10:

          106| } // {
          107|   inherit buildAndTestSubdir cargoDeps;
             |          ^
          108|

       … from call site

         at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/lib/trivial.nix:430:7:

          429|     { # TODO: Should we add call-time "type" checking like built in?
          430|       __functor = self: f;
             |       ^
          431|       __functionArgs = args;

       … while calling anonymous lambda

         at /nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source/pkgs/build-support/rust/import-cargo-lock.nix:3:1:

            2|
            3| {
             | ^
            4|   # Cargo lock file

       error: i686 Linux package set can only be used with the x86 family.
```
