From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dwarf-fortress: dfhack and TWBT fixes
Date: Fri, 21 Aug 2020 21:13:32 +0000
Message-ID: <95934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95934
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I recently got into Dwarf Fortress, and some things were not working as expected.

* dfhack itself was out of date (there now exists an `r2` release, which is considerably newer  than the `alpha0` release).
  * In this release, some path handling was reworked, so we need to patch the source in order for dfhack to find its utilities (like the tweak plugin). See the commit message for more information: https://github.com/NixOS/nixpkgs/commit/c936f7a197f0fc1cd909b34183767ec2c5060cd4.
* dfhack was complaining about being unable to initialize Ruby plugins, so I fixed it (not that I use Ruby plugins -- please let me know if this actually works). See the commit message for more information: https://github.com/NixOS/nixpkgs/commit/0bf44861ce7d14d2e1c4ca3c4ff783bdaa2c804b.
* TWBT was out of date for dfhack 0.47.04 -- there exists a fork adding support for this, so switch to it when using dfhack 0.47.04. See the commit message for more information: https://github.com/NixOS/nixpkgs/commit/f35ccafff98c8df55040ca8734646fe6f9530069.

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

Closes https://github.com/NixOS/nixpkgs/pull/88497 (superceded).
Resolves https://github.com/NixOS/nixpkgs/issues/56013 (dfhack doesn't load to a black screen for me; I've also resolved the dfhack + twbt compat issue).
Resolves https://github.com/NixOS/nixpkgs/issues/56485 (dfhack no longer complains about being unable to load the ruby library).

cc @srhb

EDIT: Sorry for the ping, Jon. Clicked on your name by mistake x)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95934
base-commit: 91db1c8aec50fbb018e103140c85fdd6678faa03
