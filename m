From: "waves" <waves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libressl: 3.4.0 -> 3.4.1, libressl_3_2: 3.2.5 -> 3.2.7, fix generated pkg-config files
Date: Tue, 19 Oct 2021 16:22:44 +0000
Message-ID: <142232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142232
X-GitHub-Login: waves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When working on #136002, I noticed that in the generated pkg-config files for LibreSSL, exec_prefix pointed to a nonexistent bin folder in the LibreSSL library derivation, instead of the proper bin derivation. Since I'm reworking that PR, I figured it may make more sense to separate out this issue, which wasn't terribly relevant to the PR in the first place. I also updated libressl_3_4 and libressl_3_2 to the latest stable versions, which handle the Let's Encrypt expiry issue.

@risicle: I removed the patch for CVE-2021-41581, since both 3.4.1 and 3.2.7 already have fixes applied. I'm not terribly familiar with the backport process, but I'm concerned this may conflict with #142029. Would it make sense to also update that to 3.2.7?

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142232
base-commit: 70285d4c4f696468630c650c61234607f1328444
