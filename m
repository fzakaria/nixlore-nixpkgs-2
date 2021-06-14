From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] google-fonts: unstable-2021-01-19 -> unstable-2021-06-12
Date: Mon, 14 Jun 2021 08:28:33 +0000
Message-ID: <126816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126816
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bump google fonts to `unstable-2021-06-12`

Also move to `stdenvNoCC` to reduce rebuilds

I garbage collect fairly often but I have quite a few instances of google-fonts in my nix-store even though it hasn't updated.
This could be resolved by moving it to just be `fetchFromGithub` and drop `mkDerivation` but because of the `outputs` the next best solution seems to be `stdenvNoCC`
```
λ fd ".*google-fonts-unstable.*" -t d /
/nix/store/xq9xkhzhvp5x861ij28d7ghsmmlyqbvi-google-fonts-unstable-2021-06-12-adobeBlank
/nix/store/9g80rj2wi2pcd2l8i8crjxhjp8fj9vra-google-fonts-unstable-2021-01-19-adobeBlank
/nix/store/8dfqhff381s4aqfgnc6sqcz4ynkfky1h-google-fonts-unstable-2021-01-19
/nix/store/jyank786cx426n66yz7iw956yd60b94x-google-fonts-unstable-2021-01-19
/nix/store/dx64fvyhvw3y6jx40dn4kr9j390ih3j2-google-fonts-unstable-2021-01-19-adobeBlank
/nix/store/y94277acj1grbyg9rz7ada6c4wnn62pr-google-fonts-unstable-2021-01-19
/nix/store/5kwp5jaym1kcd9szv4lv91rjrsbaqdsm-google-fonts-unstable-2021-01-19
/nix/store/nqv275a7414g2vjzm19ri8f4kl79i65i-google-fonts-unstable-2021-01-19-adobeBlank
/nix/store/xmcwks59b9q13fqcy3d6lq1algzy66ph-google-fonts-unstable-2021-06-12
```
```
# trimmed anything below 1k
λ fd ".*google-fonts.*" -t d / --exec du -d1
1480288	/nix/store/xmcwks59b9q13fqcy3d6lq1algzy66ph-google-fonts-unstable-2021-06-12/share
1480292	/nix/store/xmcwks59b9q13fqcy3d6lq1algzy66ph-google-fonts-unstable-2021-06-12
1345964	/nix/store/jyank786cx426n66yz7iw956yd60b94x-google-fonts-unstable-2021-01-19/share
1345968	/nix/store/jyank786cx426n66yz7iw956yd60b94x-google-fonts-unstable-2021-01-19
1345964	/nix/store/y94277acj1grbyg9rz7ada6c4wnn62pr-google-fonts-unstable-2021-01-19/share
1345968	/nix/store/y94277acj1grbyg9rz7ada6c4wnn62pr-google-fonts-unstable-2021-01-19
1345960	/nix/store/5kwp5jaym1kcd9szv4lv91rjrsbaqdsm-google-fonts-unstable-2021-01-19/share
1345964	/nix/store/5kwp5jaym1kcd9szv4lv91rjrsbaqdsm-google-fonts-unstable-2021-01-19
1346008	/nix/store/8dfqhff381s4aqfgnc6sqcz4ynkfky1h-google-fonts-unstable-2021-01-19/share
1346012	/nix/store/8dfqhff381s4aqfgnc6sqcz4ynkfky1h-google-fonts-unstable-2021-01-19

# total 13728388 or 13GiB 
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126816
base-commit: d258a6f7b4a42405d7575365a344a44895e56735
