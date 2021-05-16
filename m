From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] heimdall-gui: fix darwin build
Date: Sun, 16 May 2021 09:18:27 +0000
Message-ID: <123215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123215
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF: #122042
cc @NixOS/nixos-release-managers

Hydra failure: https://hydra.nixos.org/build/142504831/nixlog/1

Note that this does **NOT** yet result in a working heimdall-frontend.app, but is what I could fix in reasonable time. The app now launches, shows in the dock, but is 'not responding' and goes into what appears to be a tight rendering loop with nothing on screen. One CPU is pegged at 100%, and interrupting with lldb only shows AppKit / Qt stuff in the backtrace.

We seem to have a general Qt on Darwin issue here, because I had the exact same problem with Communi.app in #122563.

~~I hope the `wrapQtAppsHook` is the correct fix here, and that it is also appropriate for Linux.~~

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123215
base-commit: 9b92a817238eae3e2f3dfbc8d205a5a1c0d1461c
