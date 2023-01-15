From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sun, 15 Jan 2023 04:50:16 +0000
Message-ID: <201734.rc1070500683@nixpkgs.nixlore.dev>
In-Reply-To: <201734.rc1070497147@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev> <201734.rc1070497147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#discussion_r1070500683
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -88,13 +88,32 @@ rec {
> [...]
> +        (result.overrideAttrs args) #// {
> +          # is this even necessary?
> +          # nix-diff shows no difference in cross/non
> +          # nix-diff $(nix eval --raw "nixpkgs/$(git merge-base upstream/master HEAD)#nix.drvPath") $(nix eval --raw ".#nix.drvPath")
> +          # nix-diff $(nix eval --raw "nixpkgs/$(git merge-base upstream/master HEAD)#pkgsCross.aarch64-multiplatform.nix.drvPath") $(nix eval --raw ".#pkgsCross.aarch64-multiplatform.nix.drvPath")
> +          #overrideAttrs = fdrv:
> +          #  overrideResult (x: x.overrideAttrs fdrv);
> +        #}

no overrideAttrs after .override so something like this is necessary
```
nix-repl> p = (pkgsCross.aarch64-multiplatform.__splicedPackages.bash.overrideAttrs(_: { x = "y"; })).over
ride { withDocs = true; }
nix-repl> p.passthru
{ override = { ... }; overrideDerivation = «lambda @ /home/hm7/nixgits/my-nixpkgs/lib/customisation.nix:96:34»; shellPath = "/bin/bash"; }
```
just uncommenting it gives
```
$ nix build ".#sway" --show-trace
error:
       … while calling the 'derivationStrict' builtin

         at <nix/derivation-internal.nix>:9:12:

            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating the attribute 'paths' of the derivation 'sway-1.8'

       … while evaluating the attribute 'text' of the derivation 'sway'

       … while evaluating the attribute 'buildInputs' of the derivation 'sway-unwrapped-1.8'

       … while evaluating the attribute 'buildInputs' of the derivation 'pango-1.50.12'

       … while evaluating the attribute 'buildCommand' of the derivation 'gobject-introspection-wrapped-1.74.0'

       … from call site

         at /home/artturin/nixgits/my-nixpkgs/pkgs/development/libraries/gobject-introspection/wrapper.nix:100:11:

           99|         eval fixupPhase
          100|         ${lib.concatMapStrings (output: ''
             |           ^
          101|           mkdir -p ${"$" + "${output}"}

       … while calling 'concatMapStrings'

         at /home/artturin/nixgits/my-nixpkgs/lib/strings.nix:55:25:

           54|   */
           55|   concatMapStrings = f: list: concatStrings (map f list);
             |                         ^
           56|

       … while calling anonymous lambda

         at /home/artturin/nixgits/my-nixpkgs/pkgs/development/libraries/gobject-introspection/wrapper.nix:100:33:

           99|         eval fixupPhase
          100|         ${lib.concatMapStrings (output: ''
             |                                 ^
          101|           mkdir -p ${"$" + "${output}"}

       … while evaluating the attribute 'buildInputs' of the derivation 'gobject-introspection-1.74.0'

       … while calling 'getOutput'

         at /home/artturin/nixgits/my-nixpkgs/lib/attrsets.nix:827:23:

          826|   */
          827|   getOutput = output: pkg:
             |                       ^
          828|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … while calling anonymous lambda

         at /home/artturin/nixgits/my-nixpkgs/pkgs/stdenv/generic/make-derivation.nix:228:13:

          227|       (map (drv: drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
          228|       (map (drv: drv.__spliced.hostTarget or drv) (checkDependencyList "buildInputs" buildInputs))
             |             ^
          229|     ]

       … while calling anonymous lambda

         at /home/artturin/nixgits/my-nixpkgs/lib/lists.nix:117:29:

          116|   */
          117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          118|

       … from call site

         at /home/artturin/nixgits/my-nixpkgs/lib/lists.nix:117:32:

          116|   */
          117|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          118|

       … while calling anonymous lambda

         at /home/artturin/nixgits/my-nixpkgs/pkgs/stdenv/generic/make-derivation.nix:199:81:

          198|   checkDependencyList = checkDependencyList' [];
          199|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
             |                                                                                 ^
          200|     if lib.isDerivation dep || isNull dep || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep

       … from call site

         at /home/artturin/nixgits/my-nixpkgs/pkgs/stdenv/generic/make-derivation.nix:200:8:

          199|   checkDependencyList' = positions: name: deps: lib.flip lib.imap1 deps (index: dep:
          200|     if lib.isDerivation dep || isNull dep || builtins.typeOf dep == "string" || builtins.typeOf dep == "path" then dep
             |        ^
          201|     else if lib.isList dep then checkDependencyList' ([index] ++ positions) name dep

       … while calling 'isDerivation'

         at /home/artturin/nixgits/my-nixpkgs/lib/attrsets.nix:571:5:

          570|     # Value to check.
          571|     value: value.type or null == "derivation";
             |     ^
          572|

       … from call site

         at /home/artturin/nixgits/my-nixpkgs/pkgs/development/libraries/gobject-introspection/default.nix:84:6:

           83|   buildInputs = [
           84|     (python3.withPackages pythonModules)
             |      ^
           85|   ];

       … while calling anonymous lambda

         at /home/artturin/nixgits/my-nixpkgs/pkgs/development/interpreters/python/with-packages.nix:3:1:

            2|
            3| f: let packages = f pythonPackages; in buildEnv.override { extraLibs = packages; }
             | ^
            4|

       … from call site

         at /home/artturin/nixgits/my-nixpkgs/lib/trivial.nix:430:7:

          429|     { # TODO: Should we add call-time "type" checking like built in?
          430|       __functor = self: f;
             |       ^
          431|       __functionArgs = args;

       … while calling anonymous lambda

         at /home/artturin/nixgits/my-nixpkgs/lib/customisation.nix:88:32:

           87|       # Re-call the function but with different arguments
           88|       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                ^
           89|       # Change the result of the function call by applying g to it

       … from call site

         at /home/artturin/nixgits/my-nixpkgs/lib/customisation.nix:88:41:

           87|       # Re-call the function but with different arguments
           88|       overrideArgs = copyArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                         ^
           89|       # Change the result of the function call by applying g to it

       … while calling 'makeOverridable'

         at /home/artturin/nixgits/my-nixpkgs/lib/customisation.nix:78:24:

           77|   */
           78|   makeOverridable = f: origArgs:
             |                        ^
           79|     let

       … from call site

         at /home/artturin/nixgits/my-nixpkgs/lib/trivial.nix:430:7:

          429|     { # TODO: Should we add call-time "type" checking like built in?
          430|       __functor = self: f;
             |       ^
          431|       __functionArgs = args;

       … while calling anonymous lambda

         at /home/artturin/nixgits/my-nixpkgs/lib/customisation.nix:90:54:

           89|       # Change the result of the function call by applying g to it
           90|       overrideResult = g: makeOverridable (copyArgs (args: g (f args))) origArgs;
             |                                                      ^
           91|

       … from call site

         at /home/artturin/nixgits/my-nixpkgs/lib/customisation.nix:90:60:

           89|       # Change the result of the function call by applying g to it
           90|       overrideResult = g: makeOverridable (copyArgs (args: g (f args))) origArgs;
             |                                                            ^
           91|

       … while calling anonymous lambda

         at /home/artturin/nixgits/my-nixpkgs/lib/customisation.nix:111:29:

          110|           overrideAttrs = fdrv:
          111|             overrideResult (x: x.overrideAttrs fdrv);
             |                             ^
          112|         }

       error: function 'anonymous lambda' called with unexpected argument 'extraLibs'

       at /home/artturin/nixgits/my-nixpkgs/pkgs/build-support/buildenv/default.nix:8:2:

            7| lib.makeOverridable
            8| ({ name
             |  ^
            9|
```
