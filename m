From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] communi: fix darwin build
Date: Tue, 11 May 2021 10:11:15 +0000
Message-ID: <122563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122563
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF: #122042
@NixOS/nixos-release-managers

Hydra failure: https://hydra.nixos.org/build/142599722/nixlog/1

Note that this does **NOT** yet result in a working Communi.app, but is what I could fix in reasonable time. So the libcommuni fix should be good here, but the communi fix is partial.

The app now launches, shows in the dock, but is 'not responding' and goes into what appears to be a tight rendering loop with nothing on screen. One CPU is pegged at 100%, and interrupting with lldb only shows AppKit / Qt stuff in the backtrace.

The wrapQtAppsHook stuff is also my best guess for a fix here. Without it, the app exits immediately with `qt.qpa.plugin: Could not find the Qt platform plugin "cocoa" in ""`. But I don't know enough about Qt to understand why this would not be a problem on Linux.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122563
base-commit: 93123faae0281d2e97d12641a7cfad07c8028aff
