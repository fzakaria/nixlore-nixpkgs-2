From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] lvm2: systemd fixes and update
Date: Fri, 22 May 2020 01:36:52 +0000
Message-ID: <88565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88565
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
We're deploying `lvmthin` and they recommend running `dmeventd`, and while there is an option on the lvm2 package, it sort of didn't work.

The update is in there, because our current version is from October of 2018.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This probably needs a changelog entry and some documentation updates, because:

1. it's probably worth noting that we support lvm2 services now. You can run dmeventd simply by setting `systemd.packages = with pkgs; [ lvm2 ];` and `systemd.sockets."dm-event".wantedBy = [ "sockets.target" ];`. And mabye you also need a `lvm.conf`. (And also `lvm2.override { enable_dmeventd = true; }`).
2. `blk_availability_systemd_red_hat.service` and `lvm2_activation_generator_systemd_red_hat` are currently manually installed with these names. Using the upstream install they're simply called `blk-availability.service` and `lvm2-activation-generator`.

I haven't looked through the commit history that much, but I'm wondering why dmeventd is optional in the first place. Is the difference in closure size really that big?

There's also at least two other lvm daemons (lvmetad and lvmpoold), which we're not shipping right now.

Point 1. above might also warrant the introduction of a small module to configure dmeventd and the other daemons, if anyone is interested in those.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88565
base-commit: 56a111cec16de2d01f8bd251718238fd420c91b0
