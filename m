From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xorg.xorgserver: 1.20.8 -> 1.20.10 [20.09]
Date: Thu, 12 Nov 2020 04:27:31 +0000
Message-ID: <103552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103552
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked two separate commits:

* 1.20.8 ->1.20.9 to address vuln issue.
* 1.20.9 -> 1.20.10 to address CVE-2020-14360 and CVE-2020-25712

xorg.xorgserver: 1.20.8 -> 1.20.9
https://lists.x.org/archives/xorg-announce/2020-August/003059.html
https://lists.x.org/archives/xorg-announce/2020-August/003058.html
(cherry picked from commit 4ebe8eeb50c732756305283980ebbb534c20944e)

xorg.xorgserver: 1.20.9 -> 1.20.10
https://lists.x.org/archives/xorg-announce/2020-December/003067.html
https://lists.x.org/archives/xorg-announce/2020-December/003066.html
(cherry picked from commit 0309973b82e43873ca2bdeab5f525ca86525c734)

###### Motivation for this change
```
Report for xorg.xorgserver
     nixos-20.09: xorg-server-1.20.8 (1.20.8): pkgs/servers/x11/xorg/default.nix:2695
       Issues: 99870 (Containing 4 CVE(s)) Hash:gvrfnDj1eXL0G4YrHLZCsQ==
nixpkgs-unstable: xorg-server-1.20.9 (1.20.9): pkgs/servers/x11/xorg/default.nix:2695
       Issues: 
  CVE Block
  gvrfnDj1eXL0G4YrHLZCsQ== => CVE-2020-14346,CVE-2020-14347,CVE-2020-14361
                              CVE-2020-14362
```
Addresses #99870

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103552
base-commit: 67a1b4981dd22261afc761f5c5d176433d7b489b
