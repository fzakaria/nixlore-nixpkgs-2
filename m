From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages*.clang: fix linker invocation with LLVMgold plugin
Date: Tue, 18 May 2021 17:29:38 +0000
Message-ID: <123551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123551
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using GNU binutils, clang passes the LLVMgold.so plugin to the
linker for certain operations that require special support in the linker
like doing link time optimization (LTO). When passing the plugin to the
linker's command line, clang assumes that llvm and itself are installed
in the same prefix and thus `/path/to/clang/bin/../lib/LLVMgold.so` is
the plugin.

Since we install clang and llvm to separate store paths, this assumption
does not hold. When clang-unwrapped only had a single output, we worked
around this issue by symlinking `$out/lib/LLVMgold.so` to
`${llvm}/lib/LLVMgold.so`. However since we split all llvm packages into
multiple outputs clang's `$out` no longer has a lib directory and clang
can't discover clangs lib output on its own. As a result LTO was broken.

Instead of introducing yet another hack and having a symlink to
LLVMgold.so in `$out/lib` (despite having `$lib/lib` as well), we patch
clang to use a hard coded path to `${libllvm.lib}/lib` for discovering
`LLVMgold.so`.

Resolves #123361.

Drawback of this that the patch is not upstreamable at all and may become a
maintenance burden. An alternative solution would be to continue symlinking,
moving the symlink for `LLVMgold.so` from `$lib` to `$out`.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested in the following manner:
```nix
{ pkgs ? import ./. { } }:

let
  testBuild = llvmPackages:
    pkgs.runCommandWith {
      name = "test-${llvmPackages.clang-unwrapped.name}";
      inherit (llvmPackages) stdenv;
      derivationArgs = {
        test = ''
          #include <stdio.h>
          int main() {
            puts("Hello");
            return 0;
          }
        '';
        passAsFile = [ "test" ];
      };
    } ''
      $CC -o $out -flto -x c $testPath
    '';
in
  builtins.map testBuild [
    pkgs.llvmPackages_5
    pkgs.llvmPackages_6
    pkgs.llvmPackages_7
    pkgs.llvmPackages_8
    pkgs.llvmPackages_9
    pkgs.llvmPackages_10
    pkgs.llvmPackages_11
    pkgs.llvmPackages_12
  ]

```
```console
$ nix-build test.nix
/nix/store/kyhxyd24gpx7zals2gn6wxa75xnk3mwp-test-clang-5.0.2
/nix/store/nixj9by6lmsg7n75d92bakvcb63jf0jf-test-clang-6.0.1
/nix/store/qn97crvm3z6hp5j1hg98kn4pgccb7y0g-test-clang-7.1.0
/nix/store/lhq9jkwzs2shpi96yv9kg2ii71p1fq9s-test-clang-8.0.1
/nix/store/fq99xc97zk1lgl5ylfh2acn5h744fj51-test-clang-9.0.1
/nix/store/xfllpp4w0yzkzbxjk590chr8kb8gjs63-test-clang-10.0.1
/nix/store/mjw6lhf3mk4b3l6hs44zcm29wlkl3jyp-test-clang-11.1.0
/nix/store/9zr0rjhp2q80s63iplfa4lykpjwf3zja-test-clang-12.0.0
```
(Note that this was tested against the merge-base of staging and staging-next to lessen required rebuilds for testing.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123551
base-commit: 6543c0558b511fa5986f5aa4d0331bee0a8e357b
