From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] musescore: fix unpack on darwin
Date: Fri, 13 Nov 2020 01:03:50 +0000
Message-ID: <103651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103651
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix build error:
```
building '/nix/store/fkpnbjbyccyrjkqkg3jhv2s491r78ny6-musescore-darwin-2.1.drv'...
unpacking sources
unpacking source archive /nix/store/bgy2npvf9wcgwzq40mazjl6hwpfg1cf0-MuseScore-2.1.dmg
unpacker produced multiple directories
builder for '/nix/store/fkpnbjbyccyrjkqkg3jhv2s491r78ny6-musescore-darwin-2.1.drv' failed with exit code 1
error: build of '/nix/store/fkpnbjbyccyrjkqkg3jhv2s491r78ny6-musescore-darwin-2.1.drv' failed
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103651
base-commit: d2d4d04ceda12563aeeb0e5efd4ff7f1ad3a6257
