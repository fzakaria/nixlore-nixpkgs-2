From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Thu, 22 Jul 2021 17:01:20 +0000
Message-ID: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Sanoid does delegate the following permissions `snapshot,mount,destroy` on the whole pool of the dataset it wants to snapshot. But it also makes sure to unallow this. This PR addresses this to only delegate the permissions to datasets needed.
- Syncoid does delegate the following permissions `hold,send,snapshot,destroy` when sending and the following permissions `create,mount,receive,rollback` when receiving snapshots. Both of these set it to the whole pool rather than needed datasets. However, it doesn't ever run unallow so the permissions remain after execution. This PR addresses both of these points to only delegate permissions to datasets needed and make sure to drop them when done.

The tests (it's named sanoid, but it also tests syncoid) still works, and I've tested it both on my laptop and fileserver.

I've also took the liberty to reformat the files because the entire module files was badly indented. So it's easiest to read the diffs commit-by-commit.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131118
base-commit: 0802970566becac6d5123b0b88d093121a0a4080
