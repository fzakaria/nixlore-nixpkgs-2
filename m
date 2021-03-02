From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compilation support for systemd broken
Date: Tue, 02 Mar 2021 18:18:23 +0000
Message-ID: <114687.c789110667@nixpkgs.nixlore.dev>
In-Reply-To: <114687@nixpkgs.nixlore.dev>
References: <114687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114687#issuecomment-789110667
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's already happening...

https://github.com/NixOS/nixpkgs/blob/80308388cd77ee58823c9b6f24b46892cd359145/pkgs/os-specific/linux/systemd/default.nix#L276

When I replace it with this:
```diff
-      (buildPackages.python3Packages.python.withPackages (ps: with ps; [ python3Packages.lxml ]))
+      (python3.withPackages (ps: with ps; [ python3Packages.lxml ]))
```
I get another error which I can't explain, but is probably also related to that treewide change:
```
error: --- EvalError ------------------------------------------------------------------------------------------- nix
at: (520:79) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/pkgs/top-level/all-packages.nix

   519| 
   520|   makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = targetPackages.runtimeShell; }; }
      |                                                                               ^
   521|                               ../build-support/setup-hooks/make-wrapper.sh;

attribute 'runtimeShell' missing
```
Full log with --show-trace
```
error: --- EvalError ------------------------------------------------------------------------------------------- nix
at: (520:79) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/pkgs/top-level/all-packages.nix

   519| 
   520|   makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = targetPackages.runtimeShell; }; }
      |                                                                               ^
   521|                               ../build-support/setup-hooks/make-wrapper.sh;

attribute 'runtimeShell' missing
---------------------------------------------------- show-trace ----------------------------------------------------
trace: while evaluating the attribute 'shell' of the derivation 'hook'
at: (7:7) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/pkgs/build-support/trivial-builders.nix

     6|     stdenv.mkDerivation ({
     7|       name = lib.strings.sanitizeDerivationName name;
      |       ^
     8|       inherit buildCommand;

trace: while evaluating 'optionalString'
at: (202:5) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/lib/strings.nix

   201|     # String to return if condition is true
   202|     string: if cond then string else "";
      |     ^
   203| 

trace: from call site
at: (382:12) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/pkgs/build-support/trivial-builders.nix

   381|         cp ${script} $out/nix-support/setup-hook
   382|       '' + lib.optionalString (deps != []) ''
      |            ^
   383|         printWords ${toString deps} > $out/nix-support/propagated-build-inputs

trace: while evaluating the attribute 'buildCommand' of the derivation 'hook'
at: (7:7) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/pkgs/build-support/trivial-builders.nix

     6|     stdenv.mkDerivation ({
     7|       name = lib.strings.sanitizeDerivationName name;
      |       ^
     8|       inherit buildCommand;

trace: while evaluating the attribute 'nativeBuildInputs' of the derivation 'python3.8-lxml-4.6.2-aarch64-unknown-linux-gnu'
at: (198:11) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/pkgs/stdenv/generic/make-derivation.nix

   197|           # hash can't be the same. See #32986.
   198|           name = "${attrs.name or "${attrs.pname}-${attrs.version}"}-${stdenv.hostPlatform.config}";
      |           ^
   199|         } // {

trace: while evaluating the attribute 'outPath'
at: (164:7) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/lib/customisation.nix

   163|       drvPath = assert condition; drv.drvPath;
   164|       outPath = assert condition; drv.outPath;
      |       ^
   165|     };

trace: while evaluating anonymous lambda
at: (645:24) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/lib/lists.nix

   644|    */
   645|  unique = foldl' (acc: e: if elem e acc then acc else acc ++ [ e ]) [];
      |                        ^
   646| 

trace: from call site
at: (64:6) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/pkgs/top-level/python-packages.nix

    63|     modules = filter hasPythonModule drvs;
    64|   in unique ([python] ++ modules ++ concatLists (catAttrs "requiredPythonModules" modules));
      |      ^
    65| 

trace: while evaluating 'requiredPythonModules'
at: (62:27) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/pkgs/top-level/python-packages.nix

    61|   # Get list of required Python modules given a list of derivations.
    62|   requiredPythonModules = drvs: let
      |                           ^
    63|     modules = filter hasPythonModule drvs;

trace: from call site
at: (15:13) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/pkgs/development/interpreters/python/wrapper.nix

    14|   env = let
    15|     paths = requiredPythonModules (extraLibs ++ [ python ] ) ;
      |             ^
    16|     pythonPath = "${placeholder "out"}/${python.sitePackages}";

trace: while evaluating the attribute 'passAsFile' of the derivation 'python3-3.8.8-aarch64-unknown-linux-gnu-env'
at: (7:7) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/pkgs/build-support/trivial-builders.nix

     6|     stdenv.mkDerivation ({
     7|       name = lib.strings.sanitizeDerivationName name;
      |       ^
     8|       inherit buildCommand;

trace: while evaluating the attribute 'nativeBuildInputs' of the derivation 'systemd-minimal-247.3-aarch64-unknown-linux-gnu'
at: (198:11) in file: /nix/store/raxcccm8bxrp3vi9s2ay823janvmsvki-source/pkgs/stdenv/generic/make-derivation.nix

   197|           # hash can't be the same. See #32986.
   198|           name = "${attrs.name or "${attrs.pname}-${attrs.version}"}-${stdenv.hostPlatform.config}";
      |           ^
   199|         } // {
```
I find it very hard to dig in and see _why_ this exactly goes wrong, but I guess there's some place(s) that use `shell` and can't resolve targetPackages? I've no clue.

Another package that gives the same result: `nix build https://github.com/nixos/nixpkgs/archive/master.tar.gz#pkgsCross.aarch64-multiplatform.mininet` (just picked a random one that happens to use makeWrapper, because I guess it's related). Since it's an eval error, I'd assume you don't need to cross-compile everything to check this.
