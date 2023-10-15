From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protoc-gen-es: init at 1.10.0, protoc-gen-connect-es: init at 1.4.0
Date: Sun, 15 Oct 2023 18:27:17 +0000
Message-ID: <243432.c1763468740@nixpkgs.nixlore.dev>
In-Reply-To: <243432@nixpkgs.nixlore.dev>
References: <243432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243432#issuecomment-1763468740
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight oh, I completely overlooked that.
Those packages also weren't updated by `npm-lockfile-fix`, which I fixed in https://github.com/jeslie0/npm-lockfile-fix/pull/3

Now building the npm dependencies finally works, but the build of the package itself fails for some other reason:

Build Log
```console
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing npmBuildHook

> @bufbuild/protoc-gen-es@1.3.0 build
> ../../node_modules/typescript/bin/tsc --project tsconfig.json --module commonjs --outDir ./dist/cjs

src/declaration.ts:20:8 - error TS2307: Cannot find module '@bufbuild/protobuf' or its corresponding type declarations.

20 } from "@bufbuild/protobuf";
          ~~~~~~~~~~~~~~~~~~~~

src/declaration.ts:25:8 - error TS2307: Cannot find module '@bufbuild/protoplugin/ecmascript' or its corresponding type declarations.

25 } from "@bufbuild/protoplugin/ecmascript";
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

src/declaration.ts:32:8 - error TS2307: Cannot find module '@bufbuild/protoplugin/ecmascript' or its corresponding type declarations.

32 } from "@bufbuild/protoplugin/ecmascript";
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

src/javascript.ts:15:55 - error TS2307: Cannot find module '@bufbuild/protobuf' or its corresponding type declarations.

15 import type { DescEnum, DescField, DescMessage } from "@bufbuild/protobuf";
                                                         ~~~~~~~~~~~~~~~~~~~~

src/javascript.ts:16:44 - error TS2307: Cannot find module '@bufbuild/protobuf' or its corresponding type declarations.

16 import { proto2, proto3, ScalarType } from "@bufbuild/protobuf";
                                              ~~~~~~~~~~~~~~~~~~~~

src/javascript.ts:21:8 - error TS2307: Cannot find module '@bufbuild/protoplugin/ecmascript' or its corresponding type declarations.

21 } from "@bufbuild/protoplugin/ecmascript";
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

src/javascript.ts:28:8 - error TS2307: Cannot find module '@bufbuild/protoplugin/ecmascript' or its corresponding type declarations.

28 } from "@bufbuild/protoplugin/ecmascript";
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

src/protoc-gen-es-plugin.ts:15:40 - error TS2307: Cannot find module '@bufbuild/protoplugin' or its corresponding type declarations.

15 import { createEcmaScriptPlugin } from "@bufbuild/protoplugin";
                                          ~~~~~~~~~~~~~~~~~~~~~~~

src/typescript.ts:20:8 - error TS2307: Cannot find module '@bufbuild/protobuf' or its corresponding type declarations.

20 } from "@bufbuild/protobuf";
          ~~~~~~~~~~~~~~~~~~~~

src/typescript.ts:21:28 - error TS2307: Cannot find module '@bufbuild/protobuf' or its corresponding type declarations.

21 import { ScalarType } from "@bufbuild/protobuf";
                              ~~~~~~~~~~~~~~~~~~~~

src/typescript.ts:26:8 - error TS2307: Cannot find module '@bufbuild/protoplugin/ecmascript' or its corresponding type declarations.

26 } from "@bufbuild/protoplugin/ecmascript";
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

src/typescript.ts:33:8 - error TS2307: Cannot find module '@bufbuild/protoplugin/ecmascript' or its corresponding type declarations.

33 } from "@bufbuild/protoplugin/ecmascript";
          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

src/typescript.ts:35:31 - error TS2307: Cannot find module '@bufbuild/protoplugin/ecmascript' or its corresponding type declarations.

35 import { literalString } from "@bufbuild/protoplugin/ecmascript";
                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


Found 13 errors in 4 files.

Errors  Files
     3  src/declaration.ts:20
     4  src/javascript.ts:15
     1  src/protoc-gen-es-plugin.ts:15
     5  src/typescript.ts:20
npm ERR! Lifecycle script `build` failed with error: 
npm ERR! Error: command failed 
npm ERR!   in workspace: @bufbuild/protoc-gen-es@1.3.0 
npm ERR!   at location: /build/source/packages/protoc-gen-es 

ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--ope>
  See https://github.com/webpack/webpack/issues/14532 for more information.
```
I haven't looked much into it, but it seems like some issue with the resolution of npm workspace packages.
