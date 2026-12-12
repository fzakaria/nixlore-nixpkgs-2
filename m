From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cockpit-zfs: fix cross compile
Date: Sat, 12 Dec 2026 16:33:22 +0000
Message-ID: <601421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601421
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212163322.z8boozMR4xL5lLgHniLZGtq1p9LWfUoccPggXcaz9wU@z>

Followup of #600989

## Things done

Fix cockpit-zfs cross compilation error :
```log
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4xijsgxjb2d5hfm5zs4slc5bg096qqdb-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing yarnBerryConfigHook
Validating consistency between /build/source/yarn.lock and /nix/store/i3q6a8mkq4si2h53ss7j81g3nqw6c194-offline-aarch64-unknown-linux-gnu/yarn.lock
Validating consistency of missing-hashes.json
[94m➤[39m YN0000: Successfully set enableTelemetry to [33mfalse[39m
[94m➤[39m YN0000: Successfully set enableGlobalCache to [33mfalse[39m
[94m➤[39m YN0000: · [1mYarn 4.19.0[22m
[94m➤[39m [90mYN0000[39m: ┌ Resolution step
[94m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0085---updated_resolution_recordYN0085]8;;: │ [38;5;70m+[39m [38;5;173mresolve[39m[38;5;111m@[39m[38;5;111mpatch:resolve@npm%3A1.19.0#optional!builtin<compat/resolve>::version=1.19.0&hash=9bd1a5[39m, and [38;5;220m1[39m more.
[94m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0085---updated_resolution_recordYN0085]8;;: │ [38;5;160m-[39m [38;5;166m@electron/[39m[38;5;173mget[39m[38;5;111m@[39m[38;5;111mnpm:2.0.3[39m, [38;5;166m@sindresorhus/[39m[38;5;173mis[39m[38;5;111m@[39m[38;5;111mnpm:4.6.0[39m, [38;5;166m@szmarczak/[39m[38;5;173mhttp-timer[39m[38;5;111m@[39m[38;5;111mnpm:4.0.6[39m, [38;5;166m@types/[39m[38;5;173mcacheable-request[39m[38;5;111m@[39m[38;5;111mnpm:6.0.3[39m, [38;5;166m@types/[39m[38;5;173melectron[39m[38;5;111m@[39m[38;5;111mnpm:1.6.12[39m, and [38;5;220m48[39m more.
[94m➤[39m [90mYN0000[39m: └ Completed in 2s 546ms
[94m➤[39m [90mYN0000[39m: ┌ Post-resolution validation
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0060---incompatible_peer_dependencyYN0060]8;;: │ [38;5;173meslint[39m is listed by your project with version [38;5;111m8.57.1[39m ([38;5;111mp9abcf8[39m), which doesn't satisfy what [38;5;166m@vue/[39m[38;5;173meslint-config-typescript[39m and other dependencies request ([38;5;37m^9.10.0[39m).
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN0002]8;;: │ [38;5;166m@45drives/[39m[38;5;173mhouston-common[39m[38;5;111m@[39m[38;5;111mworkspace:houston-common[39m doesn't provide [38;5;173mmonet[39m ([38;5;111mp8e497e[39m), requested by [38;5;166m@45drives/[39m[38;5;173mhouston-common-lib[39m.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN0002]8;;: │ [38;5;166m@45drives/[39m[38;5;173mhouston-common[39m[38;5;111m@[39m[38;5;111mworkspace:houston-common[39m doesn't provide [38;5;173mneverthrow[39m ([38;5;111mp0ff6f5[39m), requested by [38;5;166m@45drives/[39m[38;5;173mhouston-common-lib[39m.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN0002]8;;: │ [38;5;173mcockpit-zfs[39m[38;5;111m@[39m[38;5;111mworkspace:zfs[39m doesn't provide [38;5;173mmonet[39m ([38;5;111mp0b1ddc[39m), requested by [38;5;166m@45drives/[39m[38;5;173mhouston-common-lib[39m.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0002---missing_peer_dependencyYN0002]8;;: │ [38;5;173mcockpit-zfs[39m[38;5;111m@[39m[38;5;111mworkspace:zfs[39m doesn't provide [38;5;173mneverthrow[39m ([38;5;111mpc33d25[39m), requested by [38;5;166m@45drives/[39m[38;5;173mhouston-common-lib[39m.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN0086]8;;: │ Some peer dependencies are incorrectly met by your project; run [38;5;111myarn explain peer-requirements <hash>[39m for details, where [38;5;111m<hash>[39m is the six-letter p-prefixed code.
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0086---explain_peer_dependencies_ctaYN0086]8;;: │ Some peer dependencies are incorrectly met by dependencies; run [38;5;111myarn explain peer-requirements[39m for details.
[94m➤[39m [90mYN0000[39m: └ Completed
[94m➤[39m [90mYN0000[39m: ┌ Fetch step
[94m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN0013]8;;: │ [38;5;220m5[39m packages were added to the project, and [38;5;220m156[39m were removed ([38;5;70m- 631.06 MiB[39m).
[94m➤[39m [90mYN0000[39m: └ Completed in 9s 521ms
[94m➤[39m [90mYN0000[39m: ┌ Link step
[93m➤[39m ]8;;https://yarnpkg.com/advanced/error-codes#yn0092---experimentalYN0092]8;;: │ ESM support for PnP uses the experimental loader API and is therefore experimental
[94m➤[39m [90mYN0000[39m: └ Completed in 4s 281ms
[93m➤[39m YN0000: · Done with warnings in 17s 214ms
Running patchShebangs in between the Link and the Build step...
patching script interpreter paths in node_modules
find: 'node_modules': No such file or directory
finished yarnBerryConfigHook
configurePhase completed in 30 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
[38;5;132m[@45drives/houston-common-lib]:[39m Process started
[38;5;132m[@45drives/houston-common-lib]:[39m /build/source/.yarn/cache/rollup-npm-4.49.0-b49ac99007-ca950eb0fb.zip/node_modules/rollup/dist/native.js:64
[38;5;132m[@45drives/houston-common-lib]:[39m 		throw new Error(
[38;5;132m[@45drives/houston-common-lib]:[39m 		      ^
[38;5;132m[@45drives/houston-common-lib]:[39m 
[38;5;132m[@45drives/houston-common-lib]:[39m Error: Cannot find module @rollup/rollup-linux-x64-gnu. npm has a bug related to optional dependencies (https://github.com/npm/cli/issues/4828). Please try `npm i` again after removing both package-lock.json and node_modules directory.
[38;5;132m[@45drives/houston-common-lib]:[39m     at requireWithFriendlyError (/build/source/.yarn/cache/rollup-npm-4.49.0-b49ac99007-ca950eb0fb.zip/node_modules/rollup/dist/native.js:64:9)
[38;5;132m[@45drives/houston-common-lib]:[39m     at Object.<anonymous> (/build/source/.yarn/cache/rollup-npm-4.49.0-b49ac99007-ca950eb0fb.zip/node_modules/rollup/dist/native.js:73:76)
[38;5;132m[@45drives/houston-common-lib]:[39m     at Module._compile (node:internal/modules/cjs/loader:1929:14)
[38;5;132m[@45drives/houston-common-lib]:[39m     at Object..js (node:internal/modules/cjs/loader:2060:10)
[38;5;132m[@45drives/houston-common-lib]:[39m     at Module.load (node:internal/modules/cjs/loader:1651:32)
[38;5;132m[@45drives/houston-common-lib]:[39m     at Module.<anonymous> (node:internal/modules/cjs/loader:1443:12)
[38;5;132m[@45drives/houston-common-lib]:[39m     at require$$0.Module._load (/build/source/.pnp.cjs:15937:31)
[38;5;132m[@45drives/houston-common-lib]:[39m     at wrapModuleLoad (node:internal/modules/cjs/loader:261:19)
[38;5;132m[@45drives/houston-common-lib]:[39m     at loadCJSModuleWithModuleLoad (node:internal/modules/esm/translators:372:15)
[38;5;132m[@45drives/houston-common-lib]:[39m     at ModuleWrap.<anonymous> (node:internal/modules/esm/translators:244:9) {
[38;5;132m[@45drives/houston-common-lib]:[39m   [cause]: Error: Required unplugged package missing from disk. This may happen when switching branches without running installs (unplugged packages must be fully materialized on disk to work).
[38;5;132m[@45drives/houston-common-lib]:[39m   
[38;5;132m[@45drives/houston-common-lib]:[39m   Missing package: @rollup/rollup-linux-x64-gnu@npm:4.49.0
[38;5;132m[@45drives/houston-common-lib]:[39m   Expected package location: /build/source/.yarn/unplugged/@rollup-rollup-linux-x64-gnu-npm-4.49.0-8fbca373a9/node_modules/@rollup/rollup-linux-x64-gnu/
[38;5;132m[@45drives/houston-common-lib]:[39m   
[38;5;132m[@45drives/houston-common-lib]:[39m   Require stack:
[38;5;132m[@45drives/houston-common-lib]:[39m   - /build/source/.yarn/cache/rollup-npm-4.49.0-b49ac99007-ca950eb0fb.zip/node_modules/rollup/dist/native.js
[38;5;132m[@45drives/houston-common-lib]:[39m       at require$$0.Module._resolveFilename (/build/source/.pnp.cjs:16051:13)
[38;5;132m[@45drives/houston-common-lib]:[39m       at wrapResolveFilename (node:internal/modules/cjs/loader:1118:27)
[38;5;132m[@45drives/houston-common-lib]:[39m       at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1142:10)
[38;5;132m[@45drives/houston-common-lib]:[39m       at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1169:12)
[38;5;132m[@45drives/houston-common-lib]:[39m       at Module.<anonymous> (node:internal/modules/cjs/loader:1341:5)
[38;5;132m[@45drives/houston-common-lib]:[39m       at require$$0.Module._load (/build/source/.pnp.cjs:15937:31)
[38;5;132m[@45drives/houston-common-lib]:[39m       at wrapModuleLoad (node:internal/modules/cjs/loader:261:19)
[38;5;132m[@45drives/houston-common-lib]:[39m       at Module.require (node:internal/modules/cjs/loader:1674:12)
[38;5;132m[@45drives/houston-common-lib]:[39m       at require (node:internal/modules/helpers:157:16)
[38;5;132m[@45drives/houston-common-lib]:[39m       at requireWithFriendlyError (/build/source/.yarn/cache/rollup-npm-4.49.0-b49ac99007-ca950eb0fb.zip/node_modules/rollup/dist/native.js:46:10)
[38;5;132m[@45drives/houston-common-lib]:[39m }
[38;5;132m[@45drives/houston-common-lib]:[39m 
[38;5;132m[@45drives/houston-common-lib]:[39m Node.js v24.22.3
[38;5;132m[@45drives/houston-common-lib]:[39m Process exited (exit code 1), completed in 0s 355ms
The command failed in workspace [38;5;166m@45drives/[39m[38;5;173mhouston-common-lib[39m[38;5;111m@[39m[38;5;111mworkspace:houston-common/houston-common-lib[39m with exit code 1
The command failed for workspaces that are depended upon by other workspaces; can't satisfy the dependency graph
Failed with errors in 0s 360ms
```
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601421
base-commit: 40047146c796fbcf56a401cd21fda618b672c5d7
