From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] picoscope: init at 6.14.44-4r5870
Date: Tue, 18 May 2021 12:19:28 +0000
Message-ID: <123511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123511
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Based on https://github.com/NixOS/nixpkgs/pull/122160

This switches to a wrapper-based approach, using nixpkgs' own mono. Sadly, I had to move to mono 5, since gtk-sharp-2.0 doesn't build with mono 6. I'm not sure that this preserves the functionality, I don't have access to the hardware right now.

It also switches to a sources.json file with an update.py script that parses the file at https://labs.picotech.com/debian/dists/picoscope/main/binary-amd64/Packages .

Closure size is still 942.6M, mainly via gtk-sharp-2_0 (807.4M).
cc @expipiplus1 @wirew0rm @SuperSandro2000 @7c6f434c

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123511
base-commit: 7458dcd956cfd5b3ef2e54c44361f71388a3858c
