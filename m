From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Initial implementation of cross-compilation to Knuth's MMIX
Date: Wed, 04 Nov 2020 14:32:56 +0000
Message-ID: <102766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102766
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Let's make Nix one of the first Linux package managers to have cross-compile support for [MMIX](https://en.wikipedia.org/wiki/MMIX)!

The following command cross-builds GNU Hello and runs it in Knuth's `mmixware` simulator for MMIX showing that indeed it works.
```sh
$ nix-shell -E 'with import ./. { }; runCommand "" { buildInputs = [ pkgsCross.mmix.hello mmixware ]; } ""' \                            
            --run 'mmix $(which hello)'
Hello, world!
```
Some variations I'm trying (failed ones are strikethroughed)
- [x] `mmix-unknown-mmixware` `libc = newlib`
- [x] ~`mmix-unknown-linux-uclib`~
- [x] ~`mmix-unknown-elf`~
- [x] ~`mmix-none-elf`~
- [ ] `mmix-elf`
- [x] `mmix`

Looks like we will only be able to use `newlib`, as it has `mmixware` [support](https://sourceware.org/git/?p=newlib-cygwin.git;a=tree;f=newlib/libc/sys/mmixware).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102766
base-commit: 9876b07bd077c8d7548e0439433b93e64fa46e85
