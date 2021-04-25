From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] ffmpeg_2: mark as insecure
Date: Sun, 25 Apr 2021 09:37:05 +0000
Message-ID: <120582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120582
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It's outdated and insecure.
closes https://github.com/NixOS/nixpkgs/issues/93984 and closes https://github.com/NixOS/nixpkgs/issues/120371

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I did not test whether the packages actually still work, just whether they build and run.

Two packages remain:
* `stepmania` might compile with a newer Ffmpeg if we use a more recent revision (no release made though) or with the vendored Ffmpeg. cc @RubenAstudillo
Package needs a new maintainer.
* `pcsxr` should also work if updated to 1.9.95. See https://aur.archlinux.org/packages/pcsxr. I gave it a try but stopped after some complications. cc @rardiol

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120582
base-commit: 4226837368068600e6afd11b5cbc6d586c7b5fa9
