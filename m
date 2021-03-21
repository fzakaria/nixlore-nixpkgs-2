From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] spidermonkey 38: drop
Date: Sun, 21 Mar 2021 02:34:53 +0000
Message-ID: <117092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117092
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Carrying around a 5 year old version of a javascript engine seems like a bad idea.

I didn't manage to test plowshare too well, but it should work, because it's all shell scripts calling `js` on the command line.

pyLoad could potentially be fixed, but they still haven't released 0.5.x and 0.4.x is [ancient](https://github.com/pyload/pyload/releases/tag/v0.4) (idk why that says 2017, if you click [the commit](https://github.com/pyload/pyload/commit/e921a8a45fa785db160d2b1e518e871028454d2f) you can see that it's from 2010), although [still maintained](https://github.com/pyload/pyload/issues/3520).
However, the commit currently in nixpkgs is from 2016 and as a former user of pyload a release this old is IMHO useless.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117092
base-commit: 8330471b98090c9f731629a766330a11d6401935
