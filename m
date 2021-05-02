From: "radhus" <radhus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] xen: add 4.15 version
Date: Sun, 02 May 2021 13:54:21 +0000
Message-ID: <121513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121513
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This brings Xen up-to-date with the latest upstream release, with all features included between 4.10 and 4.15.

This is my first PR to nixpkgs as quite new NixOS user, so please bring any feedback (and I'm sorry in advance if I missed something obvious while contributing). I'll try to check off relevant test boxes below asap.

I removed the Grub2 changes that permits it to boot under EFI, as it's not possible to boot both 4.10 and 4.15 in the same way. Will have to be for another PR.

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

Xen specific tests that might be useful:
- [ ] Booting x86_64 without EFI
- [ ] Booting arm64
- [x] Running a NixOS PVH guest under x86_64

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121513
base-commit: 8889512934037f08a9d09104d604b231095f8d02
