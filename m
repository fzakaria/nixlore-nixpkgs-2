From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnupg23: init at 2.3.1
Date: Wed, 08 Sep 2021 11:27:16 +0000
Message-ID: <137095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137095
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds the current latest version of GnuPG, v2.3.1. Given nixpkgs seems to have individual package definitions for GnuPG minor releases, this change is done in that spirit. Notably, GnuPG gained native TPM2 support in v2.3. This is a potentially very interesting feature given the wide spread of TPM2 chips and the ability to use this chip as a hardware key storage and crypto engine with the standard OpenPGP message format. Furthermore, authentication keys allow the stored keys to be used for SSH access. For instance, these changes have been pushed to GitHub using a TPM-protected authentication subkey for SSH authentication.

Trying to use this version as the system default (i.e. override `gnupg = gnupg23`) will cause a mass rebuild and fails with some packages, for instance notmuch. Thus, as a first step, this simply introduces the new package. Users can opt into using it on NixOS by setting `programs.gnupg.package = pkgs.gnupg23;`. I suspect it might be a good idea to couple the default version switch to a major release of nixpkgs?

`allow-import-of-previously-known-keys-even-without-UI.patch` does not apply any more. I'm not sure whether that's fixed in the source or whether this patch is still needed. Someone with a more in-depth knowledge of GnuPG might be able to help here?

Tagging the maintainers of GnuPG 2.2 which are added as maintainers for this package as well: @peti, @fpletz, @vrthra. I would prefer not to take over maintainership for this version.

This still includes a hack in the post setup phase where some symlinks to libexec tools collide with binaries already in the destination path. I need to debug that further.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [N/A] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137095
base-commit: 1eebd96344d1603a87263b1709590a5539fd6fbe
