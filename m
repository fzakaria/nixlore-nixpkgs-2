From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] [experiment] try using `settings` for peertube
Date: Mon, 12 Apr 2021 20:34:44 +0000
Message-ID: <119262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119262
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done
Alternative idea to https://github.com/NixOS/nixpkgs/pull/119110

@Izorkin This probably won't make it - I just want to get some feedback regarding some problems with this approach and if that can be somehow improved. It would get a mess in the other PR.

@aanderse Pinging you is evil :D but it was your idea and I need some help. (Others are also welcome to help of course)

The important file is the module.
1. The problem is that some additional options for e.g. redis are needed that are not in the official peertube configuration (`createLocally` and `passwordFile` in this case). Should I use a) the current approach of splitting these up into two places, b) putting the options into settings where they are *currently* ignored by peertube, c) put all options that are usually needed outside of `settings` like before (inconsistent) or do you have another idea?
2. any idea how I can incoporate the `settings.storage` options without a lot of option declarations?
3. Is the way the passwords are read in now fine (the future encrypted nix secrets provisioning may unify this whole approach AFAICT)?
3. Anything else that comes to your mind in regard to the `settings` implementation?


- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119262
base-commit: 0c896e754d968655826d4eeb319dde68cfb33b39
