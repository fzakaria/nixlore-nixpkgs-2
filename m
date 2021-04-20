From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] kicad: 5.1.9 -> 5.1.10; plus bunch of cleanup
Date: Tue, 20 Apr 2021 21:56:31 +0000
Message-ID: <119986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119986
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
upstream my local changes

supersedes / closes #120129

###### Things done
cleanup version string post patch removal
use latest wxPython package for kicad-unstable
link through the new /share/metainfo
bump kicad-unstable to latest commit
bump kicad to latest release

bit of cleanup
including adding a bunch of inputs in response to configuration warnings (all linux specific)

expose the new address and threads sanitation options

revert https://github.com/NixOS/nixpkgs/pull/100066/files#diff-42931fe739a41421fbba1e00b70d4ec50f620a254b86430a40df5e2a355cd820R54
as embedding the date causes a large rebuild after midnight (UTC)
additionally, reverted such a change in the libraries, as they change less often than the date does and just generates store garbage

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - `/nix/store/2rgrws9iz17rbzd3ni7pky4ps5d3zsal-kicad-5.1.9	 6751202712`
  - `/nix/store/s5nzi6n6w88yxvarha6yc3v7iwsrzs7z-kicad-5.1.10	 6751000128`
  - `/nix/store/zdzrngcbl71wbg7wsvc6zbrravc4vr6c-kicad-unstable-2020-12-23	 6914682792`
  - `/nix/store/0pl7p5176k287zxqz8m6gdhny4kmspwh-kicad-unstable-8513ca974c	 6949715408`
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119986
base-commit: 580d6f695192038972087caa8a7368ffcc61d98e
