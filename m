From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zod: 2011-03-18 -> 2011-09-06
Date: Sat, 15 May 2021 23:58:45 +0000
Message-ID: <123180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123180
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- cleanup Derivation
- add map_editor and zod_launcher
- includes monkeypatch for zod_launcher windowlayout, that is incompatible with 4k monitors
- game is playable now (appears broken/orphaned in current version)

###### Motivation for this change

Mostly motivated by the game not working currently. Without the zod_launcher one has to assemble the cli-args by hand and failure modes involve ctrl+alt+f1, pkill, xrandr and are generally unpleasant. I enjoy playing this particular game a lot.

###### Things done
- version bump
 - sources still from sourceforge (unofficial github mirror is not complete)
- parallel building (-j5) (could not get -j$(nproc) to work)
- add zod_launcher binary
  - monkey patch to remove "./zod" -> "zod"
  - add scaleFactor option to resize the fixed-sized zod_launcher window
- Cleanup the Derivation
  - big let binding for various binaries that are build by 3 make calls
  - use symlinkJoin to combine the parts

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123180
base-commit: 91f76f9fec2310e28b9cef9c99606e0a3ebe0f16
