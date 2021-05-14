From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stage-1: Log to secondary consoles
Date: Fri, 14 May 2021 21:12:48 +0000
Message-ID: <123039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123039
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation for this change

The output from `init` will only be present on the last valid `console=` parameter from the kernel command-line.

This is extremely inconvenient, when not harmful, for generic images. On many ARM platforms the serial console names differ, so there is no absolute truthful console name to use here. Additionally, this prevents logging to be shown on both the connected display, and the serial output at once.

With `bootlogd`, the output is redirected to all `console=` parameters. It also replaces the ad-hoc logging to /run/log and the logging to /dev/kmsg.

This way we should be able to get rid of one of the main annoyance with ARM platforms early boot debugging.

This has been used for a good while in Mobile NixOS.

Ideally we'd somehow do a system test that confirms it logs to multiple serial consoles, but I really don't know how we'd pull that off.

### TODO

 - [ ] Investigate input redirection
 - [ ] Decide how we handle killing bootlogd
 - [ ] Verify operation on an ARM machine

#### Input redirection

While opening this PR, I realized that this probably doesn't cover input during stage-1. Only the last `console=` would be usable as an input in that case. This is important for `boot.debug1*` use cases, and also useful if only to answer `r` to reboot the machine.

We probably can, could, and should merge this even without this being handled, as it would already be a net improvement compared to the current situation.

#### Killing bootlogd

Right now I haven't handled it at all. It gets culled at `Kill any remaining processes`, which means it will be missing all messages up to systemd starting in stage-2.

Should we:

 - Cheat and mark it as a storage daemon by prefixing its argv0 with a `@`?
 - Special case it in the loop?

Then, we can add a late `boot.postBootCommands` which includes `${pkgs.procps}/bin/pkill -x bootlogd` to kill it. Ideally order it to happen last before we `exec` into systemd.

### What even is `bootlogd`??

 - https://github.com/mobile-nixos/bootlogd

It's a minified part of `sysvinit`. The main core hasn't been touched by me. Really the main thing I did was delete the `sysvinit` around it. Then I added features that helps either Mobile NixOS or NixOS in some ways.

### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

* * *

This closes #42255.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123039
base-commit: 104af4aafad75f0e101dd27ba5f747e8aef2d8df
