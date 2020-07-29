From: "ndarwincorn" <ndarwincorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rtl8821ce: 5.5.2_34066.20200325 -> 5.8.0-050800.20200621
Date: Wed, 29 Jul 2020 06:43:48 +0000
Message-ID: <94157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94157
X-GitHub-Login: ndarwincorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Though recent changes to upstream are for 5.8 compatibility, I couldn't get a DHCP lease w/ this driver and upgrading my kernel from 5.7.9 to 5.7.10. Bumping my overlay (below, since I've seen that it helped folks the last time this module was bumped) fixed it so I'm not inclined to dig much deeper.
```
  nixpkgs.overlays = [(self: super: {
    linuxPackages_latest = super.linuxPackages_latest // {
      rtl8821ce = super.linuxPackages_latest.rtl8821ce.overrideAttrs (oldAttrs: {
        src = super.fetchFromGitHub {
          owner = "tomaspinho";
          repo = "rtl8821ce";
          rev = "8d7edbe6a78fd79cfab85d599dad9dc34138abd1";
          sha256 = "1hsf8lqjnkrkvk0gps8yb3lx72mvws6xbgkbdmgdkz7qdxmha8bp";
        };
      });
    };
  })];
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/94157
base-commit: f50f94774389baf84c04f68540bb428814c1bd06
