From: "wlib" <wlib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] audacity: 2.4.2 -> 3.0.2
Date: Mon, 03 May 2021 21:05:11 +0000
Message-ID: <121623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121623
X-GitHub-Login: wlib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The XGD-config patch is removed since it conflicts with the new version of audacity, as it was not merged upstream.

Audacity now requires their own fork of wxWidgets, according to https://wiki.audacityteam.org/wiki/Building_On_Linux - this is the cause of current trouble since I am new to nix and unsure how to integrate it. I copied the current 3.1.4 nixpkgs version of wxWidgets found at pkgs/development/libraries/wxwidgets/3.1/default.nix and modified it to retrieve the forked version, but that's it so far.

###### Motivation for this change
Audacity has not been updated to the latest major version (3) on any linux distribution that I found. That includes Ubuntu (of course), but also even Arch and Gentoo. This update is filled with bug fixes and should set us up to more easily update in the future as well.

###### Things done

The essence of the changes so far are noted in the commit message - this will not build. I am setting this up as a draft in order to invite help/suggestions to pull in wxWidgets correctly as a build dependency. I believe that this will be the only change needed to build this update correctly.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc: @lheckemann @peterhoeg

note: I closed the pull request that was from my master branch; this is a reopening with its own branch following what I have observed to be convention. The previous version was here: https://github.com/NixOS/nixpkgs/pull/121618 and it had two relevant comments that I left.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121623
base-commit: 0c75a43d6260072d79f80bc2f81357b97046e13b
