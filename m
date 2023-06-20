From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nftables: extend check redirects
Date: Tue, 20 Jun 2023 23:14:57 +0000
Message-ID: <238846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238846
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The `checkPhase` script that runs `nft --check` uses libredirect to link
/etc/services and /etc/protocols inside the sandbox. The problem is that it
resets NIX_REDIRECTS *after* running the user-provided `preCheckRuleset`, so
it's not possible to add more redirects.

This adds the generated /etc/hosts as well, needed to resolve static hostnames,
and a `:$NIX_REDIRECTS` to make this extensible.


###### Things done

- Tested via:
  - [x] `nixosTests.nat.nftables`
  - [x] `nixosTests.firewall`
- [x] Checked the manual with `nix build -f nixos/release.nix manual.x86_64-linux`
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238846
base-commit: 0d52ff67f8f9e454f8d081922c82896d6cb9fc1d
