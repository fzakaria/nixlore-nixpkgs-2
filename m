From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Tue, 20 Jul 2021 17:47:56 +0000
Message-ID: <130827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix #126285.
According to @ilya-fedin https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-882971211, the issue is caused by `libtgvoip` accidentally use another copy of webrtc library instead the `tg_owt` in `tdesktop`.

The solution should be:
1. Make `libtgvoip` also link to `tg_owt`.
2. Remove `libtgvoip` and use bundled one, which links to `tg_owt`.

I choose solution 2 because:
1. It's an internal library which is only used by telegram itself, and it's fine to use its bundled source in telegram.
2. It's forced to produce static library, is very fast to build (less than 1min) and is quite small (<2 MiB).
3. Reduce extra maintenance work and have almost no other drawback.

Things done:
- Remove system package `libtgvoip` and use bundled one for `tdesktop`.
- Do some clean up for `tg_owt` ~~and make it a shared library (like how Arch did)~~ (Arch also builds static library).

Current status:
- Voice message works.
- Voice call works.
- Group voice chat works.
- When no microphone is available, clicking `Setting` during voice chat causes the whole program to freeze.
  But It should be another unrelated issue.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

r? @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130827
base-commit: 0acf96eb7f42651147261441a384c10854a5cde5
