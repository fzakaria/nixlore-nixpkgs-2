From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gopls: don't build integration tests or documentation generator
Date: Sun, 25 Oct 2020 11:15:11 +0000
Message-ID: <101641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101641
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only are these not used, but they also have super generic names,
which is confusing when they appear on the path, and possibly leads
to conflicts with other binaries.

###### Motivation for this change

The "gopls" package currently produces a directory containing three integration test binaries and a binary simply named "doc". The "doc" binary is particularly frustratating because it also conflicts with a similarly named binary in gotools.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
Before:
$ nix path-info -f ./ -S gopls
/nix/store/373wla596ndqxygi0mr60q8wfid3y5bs-gopls-0.4.1	   62052208

After:
$ nix path-info -f ./ -S gopls
/nix/store/zb07swkmqckrk9jqzhrz9xvjpcpkfs0h-gopls-0.4.1	   53274680
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101641
base-commit: ca45bb574ddd7c4e4a855bc41a7154f0b6edddd9
