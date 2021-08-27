From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] fetchgit: Support sparse checkout
Date: Fri, 27 Aug 2021 08:47:00 +0000
Message-ID: <135881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135881
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This allow git checkout small parts of a large repo, and avoid fetching
unnecessary blobs from server.

For example, the nerd-fonts git repo, even with `--depth=1`, need network transfer > 2G. Using sparse checkout and `partialclonefilter "blob:none"`, we can fetch a subdir for < 20M:
```
{ lib, stdenvNoCC, fetchgit }:

stdenvNoCC.mkDerivation rec {
  name = "jetbrains-mono-nerdfonts";

  src = fetchgit {
    url = "https://github.com/ryanoasis/nerd-fonts.git";
    rev = "bc4416e176d4ac2092345efd7bcb4abef9d6411e";
    sparseCheckout = ''
      patched-fonts/JetBrainsMono/Ligatures
    '';
    sha256 = "04ag7p8jvs6628qfhkyh7w5584xc2d27iskwl7sq8anzjv5xmrlg";
  };

  installPhase = ''
    mkdir -p $out/share/fonts/truetype
    cp patched-fonts/JetBrainsMono/Ligatures/*/complete/*Complete.ttf $out/share/fonts/truetype
  '';

  meta = with lib; {
    description = "Iconic font aggregator, collection, & patcher. 3,600+ icons, 50+ patched fonts";
    homepage = "https://nerdfonts.com/";
    license = licenses.mit;
  };
}
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135881
base-commit: 01639cc120b1699eb9c346f533f2b3fb6f796395
