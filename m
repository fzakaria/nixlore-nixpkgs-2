From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] imagemagick: remove breaking quotes in configure
Date: Mon, 22 Mar 2021 01:22:20 +0000
Message-ID: <117158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117158
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove extraneous quotes in configure that break the content of `delegates.xml` by adding unintended spaces.

###### Motivation for this change
The current package in master is broken, because the commands in `delegates.xml` that are not available at compile time are written with an extra space. For instance `potrace` is written ` potrace`, and any command that requires `potrace` in the PATH will try to call ` potrace` and fail (e.g. try to convert a raster image to SVG).

This is caused by double quoting and an extra space in `configure.ac`. This patch fixes the error in `configure`.

The patch should be removed once the bug is fixed upstream, of course.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117158
base-commit: d70781f1039a539599a63204787a9a67f8c01990
