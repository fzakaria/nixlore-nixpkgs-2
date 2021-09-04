From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update vcsh to 2.x
Date: Sat, 04 Sep 2021 20:17:49 +0000
Message-ID: <136720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136720
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is rather a shot in the dark. I'm the one that did the work upstream overhauling the build system between 1.x and 2.x so I know what happened there, but I don't know if this packaging is anything like correct.

The major change is that we switched from a home-grown makefile to a regular autotools build with a configure that checks for dependencies and system paths, and a `make install` that puts it all in standardized locations. All standard things like `--prefix` when configuring and `DESTDIR` when installing should would as expected now.

Additionally there are bash and zsh completions that should get installed, but I don't know if this build recipe will handle that or not.

@ttuegel I'm available for questions, and by all means if this doesn't get close feel free to nuke this and handle it however is proper.

###### Motivation for this change

Upstream release:

https://github.com/RichiH/vcsh/releases/tag/v2.0.1

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136720
base-commit: ddc8a3a9829cb8ffd7cb321bc03c370782a55317
