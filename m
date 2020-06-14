From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thunderbird: Patch rpath to find libudev, which is part of systemd.
Date: Sun, 14 Jun 2020 02:00:58 +0000
Message-ID: <90275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90275
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This fixes #87642, allowing U2F to work during OAUTH2 authentication flows, which is necessary for Thunderbird to work with Google accounts which are set to require U2F as an authentication method. The fix works by ensuring that the systemd lib directory is in Thunderbird's rpath, thus allowing Thunderbird to locate libudev at runtime.

I first tried to do this by symlinking libudev, as several other packages do, but it didn't work and I don't know why. This approach does work, so it has that going for it, which is nice.

Given how subtle this issue is, it would be really nice to have an automated test for it, to prevent regressions. To write one, though, I would need to spin up a web server running some form of U2F code, and script the Thunderbird UI heavily. I'm not aware that there's any testing framework in nixpkgs for that sort of thing. So I'm not going to do that work, but if somebody with more experience writing testing harnesses in nixpkgs wants to take it on, I'd be happy to advise.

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
- [x] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90275
base-commit: f97f334a6c1b610d8dbcadb15e9c982090c664ad
