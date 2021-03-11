From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] brave: support permanent cmd args
Date: Thu, 11 Mar 2021 16:09:28 +0000
Message-ID: <115961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115961
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

To run Brave (or any Chromium based program) natively under Wayland, a command line argument has to be supplied:
`$ brave --enable-features=UseOzonePlatform --ozone-platform=wayland`
There seems to be no way to make this setting permanent. Our friends at Arch are running a small patch on the Brave binary wrapper which essentially created a config file to supply permanent command line arguments[0]. The Nix Chromium package has a more elaborate way which make command line arguments supplyable as a package attribute[1].

A general Brave/Wayland tracking issue can be found at https://github.com/NixOS/nixpkgs/issues/115956.

[0] https://wiki.archlinux.org/index.php/chromium#Making_flags_persistent
[1] https://github.com/NixOS/nixpkgs/blob/a3228bb6e8bdbb9900f30a11fe09006fdabf7b71/pkgs/applications/networking/browsers/chromium/default.nix#L20

For the general Brave/Wayland issue tracking, see https://github.com/NixOS/nixpkgs/issues/115956.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/115961
base-commit: 5165af0033eb17bc9668f21215833aa1eb203f01
