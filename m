From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.13.8 -> 0.14.0
Date: Fri, 26 Feb 2021 06:01:46 +0000
Message-ID: <114435.c786432711@nixpkgs.nixlore.dev>
In-Reply-To: <114435@nixpkgs.nixlore.dev>
References: <114435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114435#issuecomment-786432711
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `purescript.passthru.tests.minimal-module` test passes, but it appears spago doesn't work with this compiler release yet (because the latest package set is for the older version of PureScript?).  I guess this is expected, but it makes me hesitate to merge in this new PureScript if it won't work with Spago:

```console
$ nix-build -A spago.passthru.tests --option sandbox relaxed
these derivations will be built:
  /nix/store/xj72v2173g2qcayhnl6bmagkfp915qm8-spago-tests.drv
building '/nix/store/xj72v2173g2qcayhnl6bmagkfp915qm8-spago-tests.drv'...
[debug] Running `getGlobalCacheDir`
[debug] Directory "/tmp/nix-build-spago-tests.drv-0/.cache/spago" does not exist, creating...
[debug] Directory "/tmp/nix-build-spago-tests.drv-0/.cache" does not exist, creating...
[info] Initializing a sample project or migrating an existing one..
[debug] Transformed config is the same as the read one, not overwriting it
[debug] Ensuring that the package set is frozen
[debug] Running `spago upgrade-set`
[debug] Failed to parse 'purs --version' output: 
"0.14.0
"
[debug] Getting latest release for purescript/package-sets
[debug] Unable to read file "/tmp/nix-build-spago-tests.drv-0/.cache/spago/purescript-package-sets-tag.txt". Error was: /tmp/nix-build-spago-tests.drv-0/.cache/spago/purescript-package-sets-
tag.txt: getModificationTime:getFileStatus: does not exist (No such file or directory)
[debug] Attempting to use tag for "purescript/package-sets": "psc-0.13.8-20210118"
[info] Updating package-set tag to "psc-0.13.8-20210118"
Fetching the new one and generating hashes.. (this might take some time)
[info] Generating new hashes for the package set file so it will be cached.. (this might take some time)
[info] Set up a local Spago project.
[info] Try running `spago build`
[debug] Running `getGlobalCacheDir`
[debug] Transformed config is the same as the read one, not overwriting it
[debug] Ensuring that the package set is frozen
[debug] Running `spago build`
[debug] Getting transitive deps
[debug] Running `fetchPackages`
[debug] Checking if `purs` is up to date
[warn] Unable to parse compiler and package set versions, not checking if `purs` is compatible with it..
[debug] Versions we got:
[debug]  - from the compiler: Left "Failed to parse 'purs --version' output: \n\"0.14.0\n\""
[debug]  - in package set: Just (SemVer {_svMajor = 0, _svMinor = 13, _svPatch = 8, _svPreRel = [], _svMeta = []})
[debug] Directory ".spago" does not exist, creating...
[info] Installing 4 dependencies.
[debug] Running `getMetadata`
[debug] Global cache directory: "/tmp/nix-build-spago-tests.drv-0/.cache/spago"
[info] Searching for packages cache metadata..
[debug] Unable to read file "/tmp/nix-build-spago-tests.drv-0/.cache/spago/metadataV1.json". Error was: /tmp/nix-build-spago-tests.drv-0/.cache/spago/metadataV1.json: getModificationTime:get
FileStatus: does not exist (No such file or directory)
[info] Unable to find packages cache metadata, downloading from GitHub..
[debug] Fetching package psci-support
[debug] Fetching package effect
[debug] Fetching package prelude
[debug] Fetching package console
[debug] Directory ".spago/__download-psci-support-v4.0.0-bb44ff8972c2dd03/download" does not exist, creating...
[debug] Directory ".spago/__download-prelude-v4.1.1-99ff9df353acf650/download" does not exist, creating...
[debug] Directory ".spago/__download-console-v4.4.0-4cd3988367d9891e/download" does not exist, creating...
[debug] Directory ".spago/__download-effect-v2.0.1-95b3ad08ef407f52/download" does not exist, creating...
[debug] Directory "/tmp/nix-build-spago-tests.drv-0/.cache/spago/psci-support" does not exist, creating...
[debug] Directory "/tmp/nix-build-spago-tests.drv-0/.cache/spago/prelude" does not exist, creating...
[debug] Directory "/tmp/nix-build-spago-tests.drv-0/.cache/spago/console" does not exist, creating...
[debug] Directory "/tmp/nix-build-spago-tests.drv-0/.cache/spago/effect" does not exist, creating...
[debug] Directory ".spago/psci-support" does not exist, creating...
[debug] Directory ".spago/prelude" does not exist, creating...
[debug] Directory ".spago/console" does not exist, creating...
[debug] Directory ".spago/effect" does not exist, creating...
[debug] Running `globallyCache`: PackageName {packageName = "psci-support"} https://github.com/purescript/purescript-psci-support.git v4.0.0
[debug] Running `globallyCache`: PackageName {packageName = "prelude"} https://github.com/purescript/purescript-prelude.git v4.1.1
[debug] Running `globallyCache`: PackageName {packageName = "console"} https://github.com/purescript/purescript-console.git v4.4.0
[debug] Running `globallyCache`: PackageName {packageName = "effect"} https://github.com/purescript/purescript-effect.git v2.0.1
[debug] About to fetch tarball for https://github.com/purescript/purescript-psci-support/archive/v4.0.0.tar.gz
[debug] About to fetch tarball for https://github.com/purescript/purescript-prelude/archive/v4.1.1.tar.gz
[debug] About to fetch tarball for https://github.com/purescript/purescript-console/archive/v4.4.0.tar.gz
[debug] About to fetch tarball for https://github.com/purescript/purescript-effect/archive/v2.0.1.tar.gz
[debug] Fetching https://github.com/purescript/purescript-psci-support/archive/v4.0.0.tar.gz
[debug] Fetching https://github.com/purescript/purescript-prelude/archive/v4.1.1.tar.gz
[debug] Fetching https://github.com/purescript/purescript-console/archive/v4.4.0.tar.gz
[debug] Fetching https://github.com/purescript/purescript-effect/archive/v2.0.1.tar.gz
[debug] Directory "/tmp/nix-build-spago-tests.drv-0/.cache/spago/__temp--consolev4.4.0-bba5cfeccaf4eab6/download2" does not exist, creating...
[debug] Directory "/tmp/nix-build-spago-tests.drv-0/.cache/spago/__temp--psci-supportv4.0.0-5bda75491b27fcf8/download2" does not exist, creating...
[debug] Directory "/tmp/nix-build-spago-tests.drv-0/.cache/spago/__temp--effectv2.0.1-7315d8c4ad7b97f5/download2" does not exist, creating...
[info] Installing and globally caching "console"
[info] Installing and globally caching "psci-support"
[info] Installing and globally caching "effect"
[debug] Directory "/tmp/nix-build-spago-tests.drv-0/.cache/spago/__temp--preludev4.1.1-af2c945a22a2b01f/download2" does not exist, creating...
[info] Installing and globally caching "prelude"
[info] Installation complete.
[debug] Compiling with "purs"
[debug] Running command: `purs compile  ".spago/console/v4.4.0/src/**/*.purs" ".spago/effect/v2.0.1/src/**/*.purs" ".spago/prelude/v4.1.1/src/**/*.purs" ".spago/psci-support/v4.0.0/src/**/*.
purs" "src/**/*.purs" "test/**/*.purs"`
Compiling Record.Unsafe
Compiling Type.Data.Row
Compiling Type.Data.RowList
Compiling Data.NaturalTransformation
Compiling Data.Symbol
Compiling Data.Boolean
Compiling Control.Semigroupoid
Compiling Control.Category
Warning 1 of 5:

  at .spago/prelude/v4.1.1/src/Type/Data/RowList.purs:3:22 - 3:34 (line 3, column 22 - line 3, column 34)

    Kind imports are deprecated and will be removed in a future release. Omit the 'kind' keyword instead.


  See https://github.com/purescript/documentation/blob/master/errors/WarningParsingModule.md for more information,
  or to contribute content related to this warning.

Warning 2 of 5:

  at .spago/prelude/v4.1.1/src/Type/Data/Row.purs:19:21 - 19:27 (line 19, column 21 - line 19, column 27)

    Unary '#' syntax for row kinds is deprecated and will be removed in a future release. Use the 'Row' kind instead.


  See https://github.com/purescript/documentation/blob/master/errors/WarningParsingModule.md for more information,
  or to contribute content related to this warning.

Warning 3 of 5:

  in module Data.NaturalTransformation
  at .spago/prelude/v4.1.1/src/Data/NaturalTransformation.purs:17:1 - 17:54 (line 17, column 1 - line 17, column 54)

    The inferred kind for the type declaration NaturalTransformation contains polymorphic kinds.
    Consider adding a top-level kind signature as a form of documentation.
                                                                                
      type NaturalTransformation :: forall k. (k -> Type) -> (k -> Type) -> Type
                                                                                

  in type synonym NaturalTransformation

  See https://github.com/purescript/documentation/blob/master/errors/MissingKindDeclaration.md for more information,
  or to contribute content related to this warning.

Warning 4 of 5:

  in module Control.Semigroupoid
  at .spago/prelude/v4.1.1/src/Control/Semigroupoid.purs:12:1 - 13:51 (line 12, column 1 - line 13, column 51)

    The inferred kind for the class declaration Semigroupoid contains polymorphic kinds.
    Consider adding a top-level kind signature as a form of documentation.
                                                                    
      class Semigroupoid :: forall k. (k -> k -> Type) -> Constraint
                                                                    

  in type class declaration for Semigroupoid

  See https://github.com/purescript/documentation/blob/master/errors/MissingKindDeclaration.md for more information,
  or to contribute content related to this warning.

Warning 5 of 5:

  in module Control.Category
  at .spago/prelude/v4.1.1/src/Control/Category.purs:16:1 - 17:30 (line 16, column 1 - line 17, column 30)

    The inferred kind for the class declaration Category contains polymorphic kinds.
    Consider adding a top-level kind signature as a form of documentation.
                                                                
      class Category :: forall k. (k -> k -> Type) -> Constraint
                                                                

  in type class declaration for Category

  See https://github.com/purescript/documentation/blob/master/errors/MissingKindDeclaration.md for more information,
  or to contribute content related to this warning.


Error found:
in module Type.Data.RowList
at .spago/prelude/v4.1.1/src/Type/Data/RowList.purs:8:26 - 8:33 (line 8, column 26 - line 8, column 33)

  Could not match kind
                
    Type -> Type
                
  with kind
        
    Type
        

while checking that type RowList
  has kind Type
in type constructor RLProxy

See https://github.com/purescript/documentation/blob/master/errors/KindsDoNotUnify.md for more information,
or to contribute content related to this error.


[error] Failed to build.
builder for '/nix/store/xj72v2173g2qcayhnl6bmagkfp915qm8-spago-tests.drv' failed with exit code 1
error: build of '/nix/store/xj72v2173g2qcayhnl6bmagkfp915qm8-spago-tests.drv' failed
```

Maybe someone more familiar with the PureScript package set situation could weigh in?
