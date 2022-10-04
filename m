From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] onnxruntime and Python packaging improvements
Date: Tue, 04 Oct 2022 07:29:51 +0000
Message-ID: <194358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194358
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The Python bindings to onnxruntime were added by me in https://github.com/NixOS/nixpkgs/pull/193188.

Adding Python support this way is not a good way. Here a wheel was created (which is fine) and installed in a python output. The `propagated-build-inputs` file is put in the `dev` output. That's fine, except that `stdenv.mkDerivation` does not automatically add `dev` when python is included, because other outputs are only added when no output is explicitly selected. This means that when you want to use these bindings in another Python package, `pip` will complain it cannot find the dependencies of the bindings.

In this PR, the `onnxruntime` derivation outputs a wheel in the `dist` output. Then, in `python-packages.nix` we have a separate `onnxruntime` package which installs the bindings.

The Python bindings have quite some dependencies which, depending on your use case, are not required. Thus the dependency relax hook is used to remove some of these dependencies. However, using this hook pollutes the contents of the `dist` output and thus a fix was added for that hook as well.

Finally, packages that install from a wheel will now also output a dist folder, for consistency but also because if dependencies are relaxed the wheel will be different and thus there is still use in outputting it.

Note there is also an issue with protobuf versions. The `onnxruntime` bindings require an older `protobuf` and Python `protobuf` which we cannot offer. Thus `protobuf` is also removed as Python dependency.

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194358
base-commit: a17ba2a1a9aad09686ec62c80cc910a1d742a987
