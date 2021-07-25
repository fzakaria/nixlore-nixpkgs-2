From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/chromium: Check the version and that it's an official build
Date: Sun, 25 Jul 2021 10:09:51 +0000
Message-ID: <131455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131455
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also prints and screenshots the output of chrome://version which
contains useful information.

###### Motivation for this change
```
$ nix-build nixos/tests/chromium.nix -A stable -A beta -A chrome-stable -A chrome-beta -A chrome-dev
/nix/store/0np2rah7h6spcvk94y59dsvhj17d2d2k-vm-test-run-chromium-stable
/nix/store/ai1wm5jn6hb5qjrr7f8f7dj03nv6hg3f-vm-test-run-chromium-beta
/nix/store/xh52ij7wmh8k6blr5s1b3j2m0bhvn1fz-vm-test-run-chromium-chrome-stable
/nix/store/0ywqbj9fkh9ydhnxnifmz29s5wlz54s5-vm-test-run-chromium-chrome-beta
/nix/store/iwd2y2yp7fb4kysxd9zvbp3acq8z23w0-vm-test-run-chromium-chrome-dev

Chromium	92.0.4515.107 (Official Build) (64-bit)
Chromium        92.0.4515.107 (Official Build) (64-bit)
Google Chrome   92.0.4515.107 (Official Build) (64-bit)
Google Chrome   92.0.4515.107 (Official Build) beta (64-bit)
Google Chrome   93.0.4577.8 (Official Build) dev (64-bit)
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131455
base-commit: a0b7bd69ac1ff18f6cfc501700b4607b8a47bed9
