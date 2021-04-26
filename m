From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] treewide: require big-parallel on large, slow builds
Date: Mon, 26 Apr 2021 00:56:00 +0000
Message-ID: <120679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120679
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We have a few "large" packages (primarily compilers, web browsers, and statistical software) which take a long time to compile. To avoid them timing out, we would prefer that those where there's a decent benefit get scheduled onto a "big-parallel" Hydra builder instead, which allows them to use all of the cores available on the machine, rather than the 2 available on a standard builder.

This PR targets some specific packages where the compile times are >2h when run on a two-core builder, and <=~20m when on a big-parallel machine.

The goal (although I haven't thought about the scheduling theory too much...) is to try to keep the overall eval times down: if these packages are changed "alone", then building them on a more-capable machine means that the eval will complete (and thus, the channel will advance) faster. This also avoids these packages timing out (although only clickhouse is really close to that on x86-64).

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120679
base-commit: caba0b6a233503262879e62de7911b8549dce795
