From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curaPlugins.rawmouse: init at 1.0.13
Date: Mon, 05 Apr 2021 10:39:02 +0000
Message-ID: <118581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118581
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

spnav support for cura.  Tested and works out of the box.  If you want to try it (requires space mouse):
```
nix-build -E 'with import ./. {}; cura.override { plugins = [ curaPlugins.rawmouse ]; }'
```
The package is a bit awkward, because upstream puts the configuration file into the source directory so you can't configure the plugin. :-/  On the other hand, we need to modify the configuration file to include the full path to the libspnav.so library...

Longer term, it's probably best to submit a PR to the plugin to additionally read a configuration file from `~/.config/cura`, if that exists.

###### Things done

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118581
base-commit: 24d04bc1929b95f34367217986301ac3c3ac6804
