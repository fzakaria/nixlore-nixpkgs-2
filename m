From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mat2: init at 0.11.0
Date: Fri, 05 Jun 2020 03:08:25 +0000
Message-ID: <89521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89521
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds `mat2`, a program designed to remove metadata information from a variety of file types. This can be useful for not accidentally revealing personal information when sending files. Below are supported file formats:
- epub
- pdf
- ncx (epub table of contents format)
- tar
- zip
- mpeg
- wav
- gif
- jpeg
- png
- svg
- tiff
- bitmap
- portable pixmap
- css
- html
- plaintext
- mp4
- avi

Upstream is at: https://0xacab.org/jvoisin/mat2/

Added myself as maintainer as well. This is my first package, so if there are any issues with this PR please let me know and I will do my best to correct them. Package was tested on all file types except for:
- ncx
- tiff
- bitmap
- portable pixmap

as I do not have natural versions of these with metadata. Some epub files failed while testing, but I beleive this is due to issues upstream, since the software is officially still in beta.

`doCheck = false` was set, as there was an issue with internal library detection during the check phase. If there is a known solution to this, please let me know.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89521
base-commit: 810f240c2a2bc9962764b507d8c1bb67a183fbb8
