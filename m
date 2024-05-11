From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Sat, 11 May 2024 13:12:12 +0000
Message-ID: <256590.c2105741538@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#issuecomment-2105741538
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
I can't build anything with this branch:

nix build 'git+file:.?ref=darwin-cross#hello' (infinite recursion encountered)
```
% nix build 'git+file:.?ref=darwin-cross#hello' --show-trace
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'hello-2.12.1'
         whose name attribute is located at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'src' of derivation 'hello-2.12.1'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/by-name/he/hello/package.nix:14:3:

           13|
           14|   src = fetchurl {
             |   ^
           15|     url = "mirror://gnu/hello/hello-${finalAttrs.version}.tar.gz";

       … while evaluating derivation 'hello-2.12.1.tar.gz'
         whose name attribute is located at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'mirrorsFile' of derivation 'hello-2.12.1.tar.gz'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/build-support/fetchurl/default.nix:175:10:

          174|   curlOptsList = lib.escapeShellArgs curlOptsList;
          175|   inherit showURLs mirrorsFile postFetch downloadToTemp executable;
             |          ^
          176|

       … while evaluating derivation 'mirrors-list'
         whose name attribute is located at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'stdenv' of derivation 'mirrors-list'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:360:14:

          359|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          360|       inherit stdenv;
             |              ^
          361|

       … while evaluating derivation 'stdenv-darwin'
         whose name attribute is located at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/default.nix:93:14

       … while evaluating attribute 'allowedRequisites' of derivation 'stdenv-darwin'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/default.nix:84:7:

           83|     lib.optionalAttrs (allowedRequisites != null) {
           84|       allowedRequisites = allowedRequisites
             |       ^
           85|         ++ defaultNativeBuildInputs ++ defaultBuildInputs;

       … while evaluating derivation 'cctools-binutils-darwin-wrapper-1010.6'
         whose name attribute is located at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'bintools_bin' of derivation 'cctools-binutils-darwin-wrapper-1010.6'

         at «none»:0: (source not available)

       … while evaluating derivation 'cctools-binutils-darwin-1010.6'
         whose name attribute is located at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildCommand' of derivation 'cctools-binutils-darwin-1010.6'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/os-specific/darwin/binutils/default.nix:63:3:

           62|
           63|   buildCommand = ''
             |   ^
           64|     mkdir -p $out/bin $out/include

       … from call site

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/os-specific/darwin/binutils/default.nix:80:9:

           79|       ln -s "$llvmPath/$llvmTool" "$out/bin/${targetPrefix}$cctoolsTool"
           80|       ${linkManPages llvm-manpages "$llvmTool" "$cctoolsTool"}
             |         ^
           81|     done

       … while calling 'linkManPages'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/os-specific/darwin/binutils/default.nix:42:18:

           41|   linkManPages =
           42|     pkg: source: target:
             |                  ^
           43|     lib.optionalString enableManpages ''

       … from call site

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/os-specific/darwin/binutils/default.nix:43:5:

           42|     pkg: source: target:
           43|     lib.optionalString enableManpages ''
             |     ^
           44|       sourcePath=${pkg}/share/man/man1/${source}.1.gz

       … while calling 'optionalString'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/lib/strings.nix:268:5:

          267|     # String to return if condition is true
          268|     string: if cond then string else "";
             |     ^
          269|

       … while evaluating derivation 'llvm-manpages-16.0.6'
         whose name attribute is located at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute '__impureHostDeps' of derivation 'llvm-manpages-16.0.6'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:446:7:

          445|       __propagatedSandboxProfile = unique (computedPropagatedSandboxProfile ++ [ propagatedSandboxProfile ]);
          446|       __impureHostDeps = computedImpureHostDeps ++ computedPropagatedImpureHostDeps ++ __propagatedImpureHostDeps ++ __impureHostDeps ++ stdenv.__extraImpureHostDeps ++ [
             |       ^
          447|         "/dev/zero"

       … while calling anonymous lambda

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:430:30:

          429|         computedImpureHostDeps =
          430|           unique (concatMap (input: input.__propagatedImpureHostDeps or [])
             |                              ^
          431|             (stdenv.extraNativeBuildInputs

       … while calling anonymous lambda

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:436:30:

          435|         computedPropagatedImpureHostDeps =
          436|           unique (concatMap (input: input.__propagatedImpureHostDeps or [])
             |                              ^
          437|             allPropagatedDependencies);

       … while calling anonymous lambda

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:321:13:

          320|       (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHostPropagated" depsHostHostPropagated))
          321|       (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "propagatedBuildInputs" propagatedBuildInputs))
             |             ^
          322|     ]

       … from call site

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:321:18:

          320|       (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHostPropagated" depsHostHostPropagated))
          321|       (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "propagatedBuildInputs" propagatedBuildInputs))
             |                  ^
          322|     ]

       … while calling 'getOutput'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/lib/attrsets.nix:1796:23:

         1795|   */
         1796|   getOutput = output: pkg:
             |                       ^
         1797|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … while calling anonymous lambda

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/lib/lists.nix:334:29:

          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          335|

       … from call site

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/lib/lists.nix:334:32:

          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          335|

       … while calling anonymous lambda

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:276:15:

          275|     imap1
          276|       (index: dep:
             |               ^
          277|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep

       … from call site

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:277:12:

          276|       (index: dep:
          277|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |            ^
          278|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … while calling 'isDerivation'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/lib/attrsets.nix:1283:5:

         1282|   isDerivation =
         1283|     value: value.type or null == "derivation";
             |     ^
         1284|

       … while calling 'checkDrv'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/development/interpreters/python/mk-python-derivation.nix:206:26:

          205|
          206|     checkDrv = attrName: drv:
             |                          ^
          207|       if (isPythonModule drv) && (isMismatchedPython drv) then throwMismatch attrName drv

       … from call site

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/development/interpreters/python/mk-python-derivation.nix:207:35:

          206|     checkDrv = attrName: drv:
          207|       if (isPythonModule drv) && (isMismatchedPython drv) then throwMismatch attrName drv
             |                                   ^
          208|       else drv;

       … while calling 'isMismatchedPython'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/development/interpreters/python/mk-python-derivation.nix:48:24:

           47|
           48|   isMismatchedPython = drv: drv.pythonModule != python;
             |                        ^
           49|

       … while evaluating derivation 'python3-3.11.9'
         whose name attribute is located at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'CPPFLAGS' of derivation 'python3-3.11.9'

         at «none»:0: (source not available)

       … while calling anonymous lambda

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:576:11:

          575|     mapAttrs
          576|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |           ^
          577|         "The ‘env’ attribute set can only contain derivation, string, boolean or integer attributes. The ‘${n}’ attribute is of type ${builtins.typeOf v}."; v)

       … from call site

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:576:21:

          575|     mapAttrs
          576|       (n: v: assert assertMsg (isString v || isBool v || isInt v || isDerivation v)
             |                     ^
          577|         "The ‘env’ attribute set can only contain derivation, string, boolean or integer attributes. The ‘${n}’ attribute is of type ${builtins.typeOf v}."; v)

       … while calling 'assertMsg'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/lib/asserts.nix:41:5:

           40|     pred:
           41|     msg:
             |     ^
           42|     pred || builtins.throw msg;

       … while calling anonymous lambda

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/development/interpreters/python/cpython/default.nix:375:43:

          374|   env = {
          375|     CPPFLAGS = concatStringsSep " " (map (p: "-I${getDev p}/include") buildInputs);
             |                                           ^
          376|     LDFLAGS = concatStringsSep " " (map (p: "-L${getLib p}/lib") buildInputs);

       … while evaluating derivation 'configd-453.19'
         whose name attribute is located at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'stdenv' of derivation 'configd-453.19'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:360:14:

          359|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          360|       inherit stdenv;
             |              ^
          361|

       … while evaluating derivation 'bootstrap-stage4-stdenv-darwin'
         whose name attribute is located at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/default.nix:93:14

       … while evaluating attribute 'defaultNativeBuildInputs' of derivation 'bootstrap-stage4-stdenv-darwin'

         at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/default.nix:121:14:

          120|
          121|       inherit initialPath shell
             |              ^
          122|         defaultNativeBuildInputs defaultBuildInputs;

       … while evaluating derivation 'clang-wrapper-16.0.6'
         whose name attribute is located at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'bintools' of derivation 'clang-wrapper-16.0.6'

         at «none»:0: (source not available)

       … while evaluating derivation 'cctools-binutils-darwin-wrapper-1010.6'
         whose name attribute is located at /nix/store/sz8cwh05d5v895hysgishb7k094r6d7p-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'bintools_bin' of derivation 'cctools-binutils-darwin-wrapper-1010.6'

         at «none»:0: (source not available)

       error: infinite recursion encountered

       at «none»:0: (source not available)
```
