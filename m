From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [DRAFT] Add librewolf
Date: Tue, 31 Aug 2021 22:58:07 +0000
Message-ID: <136343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136343
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

#94918

And also the fact that I just found pocket re-enabled without asking Firefox to do so :|

###### Things done

This is an attempt to package Librewolf as another Firefox package, in contrast with the approach taken for #132992. It *mostly* should work exactly like a Firefox package, just with some additional patches on top, so it *almost* fits into the current Firefox packaging environment, but there are a few snags of course.

This is still very much a draft, to see what this *could* look like. Mainly asking for review of the approach; there are a few things I am unsure about or that are still missing.

Namely:

- [x] Actual testing of whether this works beyond the compilation looking ok - builds take ages...
- [ ] Update script
- [x] Applying a nested directory of patches correctly
  - I've done this with ugly hacking around `builtins.readDir`, for future update convenience, but this doesn't cover new subdirectories or suchlike. Is there a better generic function for this purpose?
- [ ] Official branding disable-toggle from the package side
  - This is currently a bit ugly in my implementation
- [ ] `/usr/lib` settings in the wrapper
  - This is generally awkward, but even more so if Firefox supplies defaults.
- [ ] Maintainership status
  - I've not read up on how to do that, I am not currently a maintainer, so can't add myself

I have done none of the formalities yet either:

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136343
base-commit: af4e583a7cb6500fe3650c22ad0456ed80e4011c
