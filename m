From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] WIP: reintroduce the systemd lib output
Date: Tue, 06 Oct 2020 17:55:10 +0000
Message-ID: <99881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99881
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Yesterday I started hacking on some changes for systemd and I think the approach might be suitable for one of our current problems with closure bloat (due to not having a `lib` output) anymore.

The basic idea is to distinguish between build-time and run-time paths in the meson world. There are paths where build results should be installed to but those aren't always the same during runtime.

One concern, to this approach, was that we must always popluate `/run/current-system/systemd` before stage-2. That is currently the case and not a reason to worry. It will be more difficult once we migrate to initrd in stage-1 but for that to happen we should probably start cleaning up a lot of other things first.

Right now I also have some changes in here that cut down on the test closure size of NixOS tests. I'm willing to file them as another PR if you do not want to mix these things.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
   - I did run the entire `small` release set and most of the "normal" NixOS tests. Haven't seen any new issues that do not look like normal test flakiness.
- [ ] check if we still need the aarch64 hack

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99881
base-commit: 692d219a9312fbe3f8b34858a7ca0e32fb72bd07
