From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tvheadend: include dtv scan tables
Date: Wed, 29 Jul 2020 06:42:23 +0000
Message-ID: <94155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94155
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I'm not regularly using tvheadend, just trying it out with an old DVB tuner I had lying around. However, when setting up the tuner, it needs to know what frequencies it should try to scan for TV service.  Normally, the tvheadend build process fetches these tables itself, however, this would not work for us with nix.   This PR makes those "dtv scan tables" available.

Before: (there are no available "predefined muxes")
![dvb](https://user-images.githubusercontent.com/1298344/88765109-dd4f1300-d12a-11ea-88e3-55b56ad8c89e.png)

After:
![dvb-new](https://user-images.githubusercontent.com/1298344/88765119-e04a0380-d12a-11ea-9812-a5dd18547c0c.png)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/94155
base-commit: 82a441d3cfcccce66500e40358a241ed9ccb7c47
