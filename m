From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] docker: 20.10.7 -> 20.10.8
Date: Wed, 04 Aug 2021 22:48:41 +0000
Message-ID: <132717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132717
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://docs.docker.com/engine/release-notes/#20108

Opening as a draft, as `docker` needs to have its own `docker-containerd` derivation for now, until they switch to `containerd >=1.5.x` - this is due to containerd only switching to go modules as of 1.5.0, and docker still using the 1.4.x tree right now. See:

> Update static binaries and containerd.io rpm and deb packages to containerd v1.4.9 and runc v1.0.1:

This is technically a "downgrade" of containerd, however it matches the version upstream intends to use. This also fixes two CVEs against containerd-1.5.1, as they are fixed both in >=1.5.4 and >=1.4.8.

I'll be finishing this up when I have a little more time than just late night cleanup, I just wanted to open this PR proactively, to fix the pinned docker-specific versions of `containerd` and `runc` :)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132717
base-commit: 0068900832a1c944eee809a823f16e2ad18d0465
