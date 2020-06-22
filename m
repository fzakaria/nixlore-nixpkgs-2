From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pip: allow setting reproducible temporary directory via NIX_PIP_INSTALL_TMPDIR
Date: Mon, 22 Jun 2020 08:55:45 +0000
Message-ID: <91272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91272
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Another approach to https://github.com/NixOS/nixpkgs/issues/81441 as https://github.com/NixOS/nixpkgs/pull/90208 caused too many regressions.

With this patch `pip` will use `NIX_PIP_INSTALL_TMPDIR` as temporary directory when defined, usual code path will be used otherwise.

I've built some packages to make sure it's working:
- [X] `pkgs.python2Packages.flask`
- [X] `pkgs.python2Packages.invoke`
- [X] `pkgs.python3Packages.flask`
- [X] `pkgs.python3Packages.invoke`
- [X] `pkgs.python3Packages.aiohttp` - not reproducible (most likely unrelated)
- [X] `pkgs.gtk-doc`
- [X] `nixos.iso_minimal.x86_64-linux` - not reproducible (obvious)

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91272
base-commit: c8c09b7dda6061bb11c6f893c0be04db83461765
