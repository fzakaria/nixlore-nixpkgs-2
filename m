From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mailspring: fix build
Date: Wed, 28 Apr 2021 20:32:26 +0000
Message-ID: <121074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121074
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Mailspring won't build with the error:
```
error: builder for '/nix/store/pi7rczafwscbqfkgmfhhr9s1nblrvg5r-mailspring-1.9.1.drv' failed with exit code 1;
   last 10 log lines:
   ... 
   > autoPatchelfHook could not satisfy dependency libXdamage.so.1 wanted by /nix/store/gl39a8v69mf2spczcsvph446vnix9n45-mailspring-1.9.1/share/mailspring/mailspring
   > Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
   For full logs, run 'nix log /nix/store/pi7rczafwscbqfkgmfhhr9s1nblrvg5r-mailspring-1.9.1.drv'.
```
This patch fixes the build by adding the `libXdamage` dependency.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121074
base-commit: dcbf56a1025e35bdf323e2c8a4273ee79de63b6e
