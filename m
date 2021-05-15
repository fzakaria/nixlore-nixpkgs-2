From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] arc_unpacker: fix build
Date: Sat, 15 May 2021 11:19:24 +0000
Message-ID: <123091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123091
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix build of the package, as it was failing before:

https://hydra.nixos.org/build/141997371/log
```console
[...]
build/source/src/algo/crypt/lcg.cc: In constructor 'au::algo::crypt::Lcg::Lcg(au::algo::crypt::LcgKind, au::u32)':
/build/source/src/algo/crypt/lcg.cc:70:24: error: 'logic_error' is not a member of 'std'
   70 |             throw std::logic_error("Unknown LCG kind");
      |                        ^~~~~~~~~~~
make[2]: *** [CMakeFiles/libau.dir/build.make:160: CMakeFiles/libau.dir/src/algo/crypt/lcg.cc.o] Error 1
[...]
```
Also submitted as a PR to the upstream repo: https://github.com/vn-tools/arc_unpacker/pull/194

ZHF: #122042

@jonringer (ping meant for @NixOS/nixos-release-managers)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123091
base-commit: 83d907fd760d9ee4f49b4b7e4b1c6682f137b573
