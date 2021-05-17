From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kicad: correct handling of share/metainfo and appdata
Date: Mon, 17 May 2021 07:56:19 +0000
Message-ID: <123329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123329
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixes #123299
(due to https://github.com/NixOS/nixpkgs/issues/82685)

###### Things done
moved the linking through of share/metainfo to an optionalString for the unstable package
and added linking through of the equivalent (share/appdata) for the stable package

bumped kicad-unstable to the latest commit and tested the result

ran `nix run nixpkgs.symlinks -c symlinks -r result | grep dangling` on both `kicad` and `kicad-unstable` as the result

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - '/nix/store/0pl7p5176k287zxqz8m6gdhny4kmspwh-kicad-unstable-8513ca974c	 6949715408'
  - `/nix/store/1zvmficgqj8cf97apxml7qf5g9zf5h9d-kicad-unstable-c33b2cfa8d	 6949738808`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

ping @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123329
base-commit: 354e005d6c7a910fd009b90360545fed8ddba4a2
