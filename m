From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] outline: 0.68.1 -> 0.69.0
Date: Tue, 25 Apr 2023 07:51:10 +0000
Message-ID: <228101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228101
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- [Changelog](https://github.com/outline/outline/releases/tag/v0.69.0)
- Diff: https://github.com/outline/outline/compare/v0.68.1...v0.69.0

This doesn't build yet, I'm getting the following errors:

Yarn output (partial)
Installation:
```
warning Resolution field "qs@6.9.7" is incompatible with requested version "qs@^6.11.0"
warning Resolution field "qs@6.9.7" is incompatible with requested version "qs@^6.11.0"
[3/4] Linking dependencies...
warning " > @benrbray/prosemirror-math@0.2.2" has incorrect peer dependency "katex@^0.13.0".
warning " > @benrbray/prosemirror-math@0.2.2" has incorrect peer dependency "prosemirror-transform@^1.2.12".
warning " > mobx-react@6.3.1" has incorrect peer dependency "react@^16.8.0 || 16.9.0-alpha.0".
warning "mobx-react > mobx-react-lite@2.2.2" has incorrect peer dependency "react@^16.8.0".
warning " > prosemirror-utils@0.9.6" has incorrect peer dependency "prosemirror-tables@^0.9.1".
warning " > styled-components@5.3.0" has unmet peer dependency "react-is@>= 16.8.0".
warning " > vite-plugin-pwa@0.14.4" has unmet peer dependency "workbox-build@^6.5.4".
warning " > vite-plugin-pwa@0.14.4" has unmet peer dependency "workbox-window@^6.5.4".
warning "vite-plugin-pwa > workbox-build > @rollup/plugin-babel@5.3.1" has incorrect peer dependency "rollup@^1.20.0||^2.0.0".
warning "vite-plugin-pwa > workbox-build > @rollup/plugin-node-resolve@11.2.1" has incorrect peer dependency "rollup@^1.20.0||^2.0.0".
warning "vite-plugin-pwa > workbox-build > @rollup/plugin-replace@2.4.2" has incorrect peer dependency "rollup@^1.20.0 || ^2.0.0".
warning "vite-plugin-pwa > workbox-build > rollup-plugin-terser@7.0.2" has incorrect peer dependency "rollup@^2.0.0".
warning "vite-plugin-pwa > workbox-build > @rollup/plugin-babel > @rollup/pluginutils@3.1.0" has incorrect peer dependency "rollup@^1.20.0||^2.0.0".
warning " > @getoutline/jest-runner-serial@2.0.0" has unmet peer dependency "jest-runner@27.x".
warning " > @relative-ci/agent@4.1.3" has unmet peer dependency "webpack@^4.0.0 || ^5.0.0-rc.1".
warning " > enzyme-adapter-react-16@1.15.7" has incorrect peer dependency "react@^16.0.0-0".
warning " > enzyme-adapter-react-16@1.15.7" has incorrect peer dependency "react-dom@^16.0.0-0".
warning "enzyme-adapter-react-16 > enzyme-adapter-utils@1.14.1" has incorrect peer dependency "react@0.13.x || 0.14.x || ^15.0.0-0 || ^16.0.0-0".
warning "enzyme-adapter-react-16 > react-test-renderer@16.14.0" has incorrect peer dependency "react@^16.14.0".
warning "enzyme-adapter-react-16 > enzyme-adapter-utils > airbnb-prop-types@2.16.0" has incorrect peer dependency "react@^0.14 || ^15.0.0 || ^16.0.0-alpha".
```
Build:
```
$ vite build
vite v4.1.3 building for production...
✓ 6103 modules transformed.
[vite-plugin-pwa:build] "ParseError" is not exported by "node_modules/katex/dist/katex.mjs", imported by "node_modules/@benrbray/prosemirror-math/dist/index.es.js".
file: /build/source/node_modules/@benrbray/prosemirror-math/dist/index.es.js:6:16
4: import { keymap } from 'prosemirror-keymap';
5: import { chainCommands, deleteSelection, newlineInCode } from 'prosemirror-commands';
6: import katex, { ParseError } from 'katex';
                   ^
7: import { Fragment, Schema } from 'prosemirror-model';
8: import { InputRule } from 'prosemirror-inputrules';
error during build:
RollupError: "ParseError" is not exported by "node_modules/katex/dist/katex.mjs", imported by "node_modules/@benrbray/prosemirror-math/dist/index.es.js".
    at error (file:///build/source/node_modules/rollup/dist/es/shared/rollup.js:2091:30)
    at Module.error (file:///build/source/node_modules/rollup/dist/es/shared/rollup.js:13125:16)
    at Module.traceVariable (file:///build/source/node_modules/rollup/dist/es/shared/rollup.js:13507:29)
    at ModuleScope.findVariable (file:///build/source/node_modules/rollup/dist/es/shared/rollup.js:11989:39)
    at ChildScope.findVariable (file:///build/source/node_modules/rollup/dist/es/shared/rollup.js:6819:38)
    at ClassBodyScope.findVariable (file:///build/source/node_modules/rollup/dist/es/shared/rollup.js:6819:38)
    at ChildScope.findVariable (file:///build/source/node_modules/rollup/dist/es/shared/rollup.js:6819:38)
    at FunctionScope.findVariable (file:///build/source/node_modules/rollup/dist/es/shared/rollup.js:6819:38)
    at ChildScope.findVariable (file:///build/source/node_modules/rollup/dist/es/shared/rollup.js:6819:38)
    at CatchScope.findVariable (file:///build/source/node_modules/rollup/dist/es/shared/rollup.js:6819:38)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
```
Any Input would be appreciated. I've tried using `mkYarnPackage` as well, to no avail.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

cc @cab404

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228101
base-commit: abdbf67a29e2985aa4ef669d8cf7a0de06d5b799
