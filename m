From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tensorflow-lite: 2.5.0 -> 2.13.0, switch build to bazel
Date: Wed, 28 Jun 2023 12:51:05 +0000
Message-ID: <240333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240333
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds a recent version of `tensorflow-lite` with Bazel. It successfully builds a `libtensorflowlite_c.so` file on `x86_64_linux`~~, but it's a WIP with lots of remaining issues:~~

The original package used Make, but was understandably never updated because Tensorflow actually removed their Make-based build files, leaving only the options to switch to CMake or Bazel.

I tried switching to CMake, as did @risicle here: https://github.com/NixOS/nixpkgs/compare/master...risicle:nixpkgs:ris-tensorflow-lite-2.11.1. My impression was that it looks like a huge pain to re-do all the vendoring for CMake and I couldn't really figure it out. It looks like he got further than I did. @mweinelt tried to fix the Make-based build by downgrading flatbuffers (https://github.com/NixOS/nixpkgs/pull/217599).

## solved issues (see comments)

Click here ...
### find the correct target to build

I could not figure out how to produce a static library as the Make-based build did. I think the CMake-based build could do this, but I'm hoping the Bazel-based build can do it too somehow if you give it the right target/config.

So far I have only used queries like this to find the target(s) we are looking for:
```
bazel query 'attr(visibility, "//visibility:public", //tensorflow/lite/c:*)'
```
### make the output look like the previous version if required

The last successful build of `tensorflow-lite` [as determined by hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.tensorflow-lite.x86_64-linux/latest) was `/nix/store/r2s21n0b4nws0sd664z1df9l3dr6xzyc-tensorflow-lite-2.5.0` which had the following output:
```
> tree -L 3 /nix/store/r2s21n0b4nws0sd664z1df9l3dr6xzyc-tensorflow-lite-2.5.0
/nix/store/r2s21n0b4nws0sd664z1df9l3dr6xzyc-tensorflow-lite-2.5.0
├── bin
│   ├── benchmark_model
│   ├── benchmark_model_performance_options
│   └── minimal
├── include
│   └── tensorflow
│       └── lite
└── lib
    ├── benchmark-lib.a
    └── libtensorflow-lite.a
```
Do users need this to be replicated? Should the include files live in their own output instead?
If those benchmark files are required how can we produce them with Bazel?

### deal with different architectures

The `sha256` we get from Bazil fetching all the dependencies might be different for various platforms as it is the case for the regular Tensorflow package. This should be verified an implemented similarly if necessary. I don't have easy access to hardware other than `x86_64-linux`.

### CVEs

The previous version was not building because known vulnerabilities (https://github.com/NixOS/nixpkgs/pull/229370). I'm assuming those should be fixed by now and there are no new open CVEs for the new version but we should verify this to make sure.

### add options to optimize the output

Should we tell Bazel more about the target, like which instruction set extensions to target?

### test the output artifact

I have not done anything with the `.so` file yet that falls out of the build right now. We should manually verify that the final artifact is working, add tests or make Bazel run tests.

### merge with the regular tensorflow package

It might make sense for tensorfow-lite to live on as a configuration of the regular Bazel-based build of Tensorflow right away or later on. I am not sure if that would be a good/better approach than having a completely different package. Feedback on this is welcome especially by people who have contributed to or work a lot with this or the regular Tensorflow package.

## remaining issues

none

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/240333
base-commit: 684c17c429c42515bafb3ad775d2a710947f3d67
