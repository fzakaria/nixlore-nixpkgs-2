From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bazel_1: fix build on darwin
Date: Thu, 08 Oct 2020 06:52:15 +0000
Message-ID: <100012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100012
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF: #97479
cc: @NixOS/nixos-release-managers

Uses clang_8 instead of clang_7 on darwin to fix thread_local error.

The build runs through successfully but bazel fails to start the server:
```bash

Build successful! Binary is here: /private/tmp/nix-build-bazel-1.2.1.drv-0/bazel_src/output/bazel
Extracting Bazel installation...
WARNING: --batch mode is deprecated. Please instead explicitly shut down your Bazel server using the command "bazel shutdown".
installing
post-installation fixup
patching script interpreter paths in /nix/store/y6sdsgns53cirjwplyl7gpsdrvhkgjjb-bazel-1.2.1
running install tests
$TEST_TMPDIR defined: output root default is '/private/tmp/nix-build-bazel-1.2.1.drv-0' and max_idle_secs default is '15'.
Extracting Bazel installation...
Starting local Bazel server and connecting to it...

Server terminated abruptly (error code: 14, error message: 'Socket closed', log file: '/private/tmp/nix-build-bazel-1.2.1.drv-0/_bazel_nixbld1/734e1a1fb0129200ec302097141b437e/server/jvm.out')
```
Could anybody with more knowledge about `bazel` jump in and help me finish this pr?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100012
base-commit: cf8eb801769626a40a727319aa7742f8eb7d1b11
