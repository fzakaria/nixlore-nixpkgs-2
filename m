From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] newsflash: fix build
Date: Sun, 30 May 2021 00:51:13 +0000
Message-ID: <124918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124918
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[obfstr 0.2.4](https://github.com/CasualX/obfstr/blob/v0.2.4/build.rs#L5) fails to set RUSTC_BOOTSTRAP in its build script because cargo build scripts are forbidden from setting RUSTC_BOOTSTRAP since [rustc 1.52.0](https://github.com/rust-lang/rust/blob/1.52.0/RELEASES.md#compatibility-notes)

~~Tested on nixos on nixos-unstable branch, but on master branch it hangs on webkitgtk build~~
ofborg builds, so I assume it should work on master too

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124918
base-commit: ed4857612db921da509e10e0ee65a266758a5f96
