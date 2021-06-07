From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Switch buildBazelPackage fetchConfigured on by default
Date: Mon, 07 Jun 2021 04:02:11 +0000
Message-ID: <126034.c855557920@nixpkgs.nixlore.dev>
In-Reply-To: <126034@nixpkgs.nixlore.dev>
References: <126034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126034#issuecomment-855557920
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126034` at 233b6859 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages skipped due to time constraints:

- envoy
- gpt2tc
- pomerium
- python38Packages.arviz
- python38Packages.baselines
- python38Packages.dm-sonnet
- python38Packages.edward
- python38Packages.graph_nets
- python38Packages.mask-rcnn
- python38Packages.optuna
- ...

  3 packages built successfully:

- bazel-watcher
- gvisor
- nixos-install-tools

  11 suggestions:

- warning: unused-argument

Unused argument: `protobuf`.
Near pkgs/applications/virtualization/gvisor/default.nix:14:3:
```
   |
14 | , protobuf
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/go-modules/generic/default.nix:223:5:
```
    |
223 |     installPhase = args.installPhase or ''
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/bazel-watcher/default.nix:11:5:
```
   |
11 |     ./use-go-in-path.patch
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/gvisor/default.nix:108:5:
```
    |
108 |     installPhase = ''
    |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/build-support/build-bazel-package/default.nix:55:10:
```
   |
55 |   inherit name bazelFlags bazelBuildFlags bazelFetchFlags bazelTarget;
   |          ^
```
Near pkgs/development/tools/bazel-watcher/default.nix:16:3:
```
   |
16 |   version = "0.14.0";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/bazel-watcher/default.nix:71:5:
```
   |
71 |     installPhase = ''
   |     ^
```
- warning: unused-argument

Unused argument: `future`.
Near pkgs/development/python-modules/tensorflow/default.nix:7:3:
```
  |
7 | , future, setuptools, wheel, keras-preprocessing, google-pasta
  |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/build-support/build-bazel-package/default.nix:55:10:
```
   |
55 |   inherit name bazelFlags bazelBuildFlags bazelFetchFlags bazelTarget;
   |          ^
```
Near pkgs/applications/virtualization/gvisor/default.nix:56:3:
```
   |
56 |   version = "20210518.0";
   |   ^
```
- warning: unused-argument

Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/tensorflow/default.nix:4:36:
```
  |
4 | , buildPythonPackage, pythonOlder, pythonAtLeast, python
  |                                    ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/http/envoy/default.nix:99:5:
```
   |
99 |     installPhase = ''
   |     ^
```
- warning: unused-argument

Unused argument: `callPackage`.
Near pkgs/applications/virtualization/gvisor/default.nix:4:3:
```
  |
4 | , callPackage
  |   ^
```
--------

Result of `nixpkgs-review pr 126034` at 233b6859 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.tensorflowWithCuda
- python39Packages.tensorflowWithCuda

  25 packages skipped due to time constraints:

- python38Packages.arviz
- python38Packages.baselines
- python38Packages.dm-sonnet
- python38Packages.edward
- python38Packages.graph_nets
- python38Packages.mask-rcnn
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.scikit-tda
- ...

  2 packages built successfully:

- bazel-watcher
- nixos-install-tools

  5 suggestions:

- warning: unused-argument

Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/tensorflow/default.nix:4:36:
```
  |
4 | , buildPythonPackage, pythonOlder, pythonAtLeast, python
  |                                    ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/bazel-watcher/default.nix:11:5:
```
   |
11 |     ./use-go-in-path.patch
   |     ^
```
- warning: unused-argument

Unused argument: `future`.
Near pkgs/development/python-modules/tensorflow/default.nix:7:3:
```
  |
7 | , future, setuptools, wheel, keras-preprocessing, google-pasta
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/bazel-watcher/default.nix:71:5:
```
   |
71 |     installPhase = ''
   |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/build-support/build-bazel-package/default.nix:55:10:
```
   |
55 |   inherit name bazelFlags bazelBuildFlags bazelFetchFlags bazelTarget;
   |          ^
```
Near pkgs/development/tools/bazel-watcher/default.nix:16:3:
```
   |
16 |   version = "0.14.0";
   |   ^
```
