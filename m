From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "element-desktop: set dbus default for firefox"
Date: Thu, 27 May 2021 22:08:56 +0000
Message-ID: <124703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124703
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit becc715b8978f9fdf973da30637bbc5fc871fcf4.

###### Motivation for this change
#123777 broke opening links for an X11 user (and presumably all of them)
https://github.com/NixOS/nixpkgs/issues/120228#issuecomment-849019126

this will break opening links for at least sway users, but they can set `MOZ_DBUS_REMOTE` before running `element-desktop`
and i'm not aware of an inverse approach for X11 users (and since there's probably more of those, they should be preferred for the default working solution)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notes

@buckley310 suggested setting MOZ_DBUS_REMOTE for firefox, which as i understand it would make firefox on X11 also use dbus as well
but i'm guessing that would bring unintended consequences and seems a bit of a big change for a quick fix for the current breakage

ping @symphorien who merged my original PR
ping @primeos (sway maintainer), @lovesegfault and @mweinelt (firefox maintainers) in case they can suggest a better approach


this breakage got into 21.05 so i'll open a backport PR in a few days if no other solution is found by then

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124703
base-commit: 572eb44019605daee52760585084d2f31a1ec1ba
