From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mongodb-compass: 1.17.0 -> 1.22.1
Date: Fri, 18 Sep 2020 06:28:34 +0000
Message-ID: <98198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98198
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes segmentation fault and upgrades the package

###### Motivation for this change

MongoDB Compass was marked as broken in release 20.03 due to a segmentation fault. Apparently there was an issue with setuid of the chromium executable.

I followed the PKGBUILD from the AUR package of mongodb-compass and changed the build accordingly, while also upgrading the package version.

I use this build successfully as a package override on my 20.03 installation and I thought of contributing my code to the community. I hope this will work with unstable as well.

I haven't updated meta.maintainer because I'm not the original author of this file.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98198
base-commit: 68c436b0ccc892c133d6d43a8355e81718829c55
