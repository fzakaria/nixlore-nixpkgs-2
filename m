From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] webkitgtk: fix build on darwin
Date: Sat, 13 Mar 2021 17:29:30 +0000
Message-ID: <116233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116233
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is not ready for review (but open to input).

WebkitGTK is currently broken on darwin, trying to continue on @matthewbauer's work and @jmercouris's patches from nyxt (which motivates this PR).

Right now, it seems like there are some apple specific checks not working, wondering if it's an 10.12 SDK issue:
```
❯ nix build '.#webkitgtk'
warning: Git tree '/Users/michael/Repositories/nix/nixpkgs' is dirty
error: builder for '/nix/store/ndcyvi13afsjvfdsvkrq0wqqr26z49lh-webkitgtk-2.30.5.drv' failed with exit code 1;
       last 10 log lines:
       > #if OS(DARWIN) && TARGET_OS_TV
       >                   ^
       > ../Source/WTF/wtf/PlatformOS.h:77:19: warning: 'TARGET_OS_WATCH' is not defined, evaluates to 0 [-Wundef]
       > #if OS(DARWIN) && TARGET_OS_WATCH
       >                   ^
       > ../Source/WTF/wtf/RAMSize.cpp:62:2: error: "Missing a platform specific way of determining the available RAM"
       > #error "Missing a platform specific way of determining the available RAM"
       >  ^
       > 3 warnings and 1 error generated.
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/ndcyvi13afsjvfdsvkrq0wqqr26z49lh-webkitgtk-2.30.5.drv'
```
###### Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/116233
base-commit: 5e367ecef917dadbe3e977b281a33c1fc9cf6e59
