From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bucklespring: init at 2021-01-21
Date: Fri, 22 Jan 2021 09:20:27 +0000
Message-ID: <110454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110454
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
clickety clack keyboard's cool

###### Things done
packaged a tool to produce buckling spring keyboard sounds on keyboard events  
added as 2 attributes as it can be built for X11 or to use libinput, with the default being X11 as that's more common  
with libinput it works on wayland and even bare terminals, but requires the user running it to be in the `input` group (this is noted in the longDescription)  
this should maybe be set up via `programs.bucklespring.enable` but i got stuck on getting that to work a few too many times for something this silly

used the latest master commit because the latest release is 4 years old and several features have been added since

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - `185854608` for `bucklespring-x11`
  - `187148680` for `bucklespring-libinput`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110454
base-commit: b2fb06e4779cb6b9ec73155c4f72430e0e69ba9d
