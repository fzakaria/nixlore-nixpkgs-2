From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kimageformats: enable AVIF support
Date: Wed, 23 Jun 2021 03:10:05 +0000
Message-ID: <127862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127862
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the libavif library to build the inputs of kimageformats so that it
can recognize [AVIF](https://en.wikipedia.org/wiki/AV1#AV1_Image_File_Format_(AVIF)) files.
This enables KDE based apps like gwenview to view avif files.

This patch has been tested as follows: In order for tools like gwenview to even know that it is an avif file, they need to know the mime type. This was done by #126050 which will be pulled into master in #127151. I've rebased this patch onto d90080e1f6282b3b7b5ed9ff0a5cd6f950655ba5 and booted a system with that config. I was able to view avif files and thumbnails showed up successfully.

###### Motivation for this change

closes #125920

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127862
base-commit: 0ff9967dac0c2184cb171e058d8093af8cd4367f
