From: "jktjkt" <jktjkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: gatt: new package
Date: Mon, 05 Oct 2020 22:15:42 +0000
Message-ID: <99669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99669
X-GitHub-Login: jktjkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the upstream git repo is missing the tag for the latest
release that is available on pypi. However, the soucre tarball *is*
available for downlaod from pypi, so let's use that one.

###### Motivation for this change

I wanted to use [a simple Python app for Bluetooth control of my IKEA Idasen sit-stand desk](https://github.com/rhyst/idasen-controller) on my new NixOS installation. That application uses some Python modules that require C extensions (GLib introspection, dbus,...), and it was painful to install that on NixOS via `pip`. The only package that was not in NixOS already is this one, so here we go.

###### Things done

After configuring the app, I can now run it like this: `nix-shell -p 'python3.withPackages (ps: with ps; [ gatt-python pyaml ])' --run 'python main.py --sit'`, which is awesome.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
  - ~~sorry, just starting with nix~~ on by default
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - n/a I believe
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  - there are none
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - It isn't a binary, instead it's a Python script, but `nix-shell -p 'python3.withPackages (ps: with ps; [ gatt-python ])' --run 'gattctl --discover'` works
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - the dir contents looks sane
- [x] Ensured that relevant documentation is up to date
  - there's none, it's a python library package
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
 - I'm not adding myself as a maintainer because I don't know how that works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99669
base-commit: e0c48efc170866a8889b6b758aac10e6d04a4d9b
