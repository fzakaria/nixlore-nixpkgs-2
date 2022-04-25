From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] protoc-gen-doc: 1.5.0 -> 1.5.1
Date: Mon, 25 Apr 2022 20:25:28 +0000
Message-ID: <170318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170318
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[NEEDS FEEDACK] [Help! OfBorg is sad]

protoc-gen-doc: 1.5.0 -> 1.5.1

* Renamed, removed "unstable" from `pname`: Was this a bad idea? It seems so!

* Tests enabled
```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestPFilter
--- PASS: TestPFilter (0.00s)
=== RUN   TestParaFilter
--- PASS: TestParaFilter (0.00s)
=== RUN   TestNoBrFilter
--- PASS: TestNoBrFilter (0.00s)
=== RUN   TestAnchorFilter
--- PASS: TestAnchorFilter (0.00s)
=== RUN   TestParseOptionsForBuiltinTemplates
--- PASS: TestParseOptionsForBuiltinTemplates (0.00s)
=== RUN   TestParseOptionsForSourceRelative
--- PASS: TestParseOptionsForSourceRelative (0.00s)
=== RUN   TestParseOptionsForCustomTemplate
--- PASS: TestParseOptionsForCustomTemplate (0.00s)
=== RUN   TestParseOptionsForExcludePatterns
--- PASS: TestParseOptionsForExcludePatterns (0.00s)
=== RUN   TestParseOptionsWithInvalidValues
--- PASS: TestParseOptionsWithInvalidValues (0.00s)
=== RUN   TestRunPluginForBuiltinTemplate
--- PASS: TestRunPluginForBuiltinTemplate (0.00s)
=== RUN   TestRunPluginForCustomTemplate
--- PASS: TestRunPluginForCustomTemplate (0.00s)
=== RUN   TestRunPluginWithInvalidOptions
--- PASS: TestRunPluginWithInvalidOptions (0.00s)
=== RUN   TestRunPluginForSourceRelative
--- PASS: TestRunPluginForSourceRelative (0.00s)
=== RUN   TestRenderers
--- PASS: TestRenderers (0.01s)
=== RUN   TestNewRenderType
--- PASS: TestNewRenderType (0.00s)
=== RUN   TestNewRenderTypeUnknown
--- PASS: TestNewRenderTypeUnknown (0.00s)
=== RUN   TestTemplateProperties
--- PASS: TestTemplateProperties (0.00s)
=== RUN   TestFileProperties
--- PASS: TestFileProperties (0.00s)
=== RUN   TestFileEnumProperties
--- PASS: TestFileEnumProperties (0.00s)
=== RUN   TestFileExtensionProperties
--- PASS: TestFileExtensionProperties (0.00s)
=== RUN   TestMessageProperties
--- PASS: TestMessageProperties (0.00s)
=== RUN   TestNestedMessageProperties
--- PASS: TestNestedMessageProperties (0.00s)
=== RUN   TestMultiplyNestedMessages
--- PASS: TestMultiplyNestedMessages (0.00s)
=== RUN   TestMessageExtensionProperties
--- PASS: TestMessageExtensionProperties (0.00s)
=== RUN   TestFieldProperties
--- PASS: TestFieldProperties (0.00s)
=== RUN   TestFieldPropertiesProto3
--- PASS: TestFieldPropertiesProto3 (0.00s)
=== RUN   TestFieldPropertiesProto3Optional
--- PASS: TestFieldPropertiesProto3Optional (0.00s)
=== RUN   TestServiceProperties
--- PASS: TestServiceProperties (0.00s)
=== RUN   TestServiceMethodProperties
--- PASS: TestServiceMethodProperties (0.00s)
=== RUN   TestExcludedComments
--- PASS: TestExcludedComments (0.00s)
PASS
ok  	github.com/pseudomuto/protoc-gen-doc	0.021s
=== RUN   TestCode
flag provided but not defined: -whoawhoawhoa
--- PASS: TestCode (0.00s)
=== RUN   TestHasMatch
flag provided but not defined: -watthewhat
--- PASS: TestHasMatch (0.00s)
=== RUN   TestShowHelp
--- PASS: TestShowHelp (0.00s)
=== RUN   TestShowVersion
--- PASS: TestShowVersion (0.00s)
=== RUN   TestPrintHelp
--- PASS: TestPrintHelp (0.00s)
=== RUN   TestPrintVersion
--- PASS: TestPrintVersion (0.00s)
=== RUN   TestInvalidFlags
--- PASS: TestInvalidFlags (0.00s)
=== RUN   TestHandleFlags
--- PASS: TestHandleFlags (0.00s)
PASS
ok  	github.com/pseudomuto/protoc-gen-doc/cmd/protoc-gen-doc	0.003s
=== RUN   TestTransform
--- PASS: TestTransform (0.00s)
PASS
ok  	github.com/pseudomuto/protoc-gen-doc/extensions/envoyproxy_validate	0.002s
=== RUN   TestTransform
--- PASS: TestTransform (0.00s)
PASS
ok  	github.com/pseudomuto/protoc-gen-doc/extensions/google_api_http	0.002s
=== RUN   TestTransform
--- PASS: TestTransform (0.00s)
PASS
ok  	github.com/pseudomuto/protoc-gen-doc/extensions/validator_field	0.002s
```
###### Description of changes

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170318
base-commit: c552713c8a03f31ad64f49ba1afa46d9b8788851
