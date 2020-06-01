From: "avanov" <avanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ATS2: add support for Darwin platform with a GCC toolchain
Date: Mon, 01 Jun 2020 02:40:58 +0000
Message-ID: <89283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89283
X-GitHub-Login: avanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Current master branch doesn't contain a derivation for the current stable ATS2 (0.4.0), and MacOS is exempt from supported platforms

###### Things done

* ATS2 version is upgraded to 0.4.0
* ATS2-Contrib and ATS2 tarballs have appropriate sha256 checksums
* metadata now contains `platforms.darwin` - this is possible through explicit passing of `gccStdenv` to the derivation on Darwin.
* as I use Jetbrains' IDEs heavily, a corresponding gitignore entry was added.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89283
base-commit: 5af7d3ebbda6d9db0c7c5f98a6a135887ed6848a
