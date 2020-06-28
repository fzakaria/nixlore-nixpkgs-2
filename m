From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-jsonrpc-server: remove ujson version contraint
Date: Sun, 28 Jun 2020 08:11:54 +0000
Message-ID: <91707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91707
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Since https://github.com/NixOS/nixpkgs/commit/141a029ad733a539f20b34c1ff14f5511f55a05b the version constraint of the ujson dependency is changed via `sed` from "ujson<=1.35" to "ujson>=1.35" to allow for for a newer ujson version.
This is bad for adaptability. If one decides to actually include a correct version of ujson (by using mach-nix for example), then the installation fails despite all dependencies are correct.

I think a better way to bypass upstream version containts is to just remove them.
@Mic92

###### Things done
Modify the sed command to replace `'ujson<=XXX'` with `'ujson'`

`ujson` builds were failing when using nixpkgs-review, but I guess this has other reasons !?

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91707
base-commit: 5ac887002411b552330acb80eacd8f555e377d80
