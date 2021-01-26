From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cpython: add separateDebugInfo v2
Date: Tue, 26 Jan 2021 21:22:39 +0000
Message-ID: <110893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110893
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is my second attempt at #93083 which had to be reverted due to the increased size of `libpython*.a`. This was because separating debug info doesn't work with static libraries and so it just gets left in place. My fairly simple solution here is to just explicitly unconditionally strip it in `postInstall`.

Also I note that this is only for py3, because cpython2 has been split out to a separate derivation. It's similar enough though and I could add this there too if things go well with py3.

Tested on `master` (before I rebased to `staging`) on non-nixos linux, nixos & macos 10.14 (all x86_64). Obviously, I have *not* performed a full rebuild.

Seeing as this is such a core dependency, are there any of the weirder ports that should be tested? I tried to make the `$STRIP -S` command as universal as possible but I guess it _could_ break some more exotic systems.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110893
base-commit: e0939cce9fe52895878ed69dff052ca5af3aadff
