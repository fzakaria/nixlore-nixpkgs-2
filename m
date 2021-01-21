From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update all skaware packages (s6, s6-rc, execline etc)
Date: Thu, 21 Jan 2021 19:13:14 +0000
Message-ID: <110381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110381
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This pull request updates all [skaware software packages](https://skarnet.org/software), most notably: the `s6` supervising system, the underlying libraries and related tools.

I have successfully tested this against my work in progress branch of the very experimental [nix-processmgmt](https://github.com/svanderburg/nix-processmgmt) framework that adds `s6-rc` support: https://github.com/svanderburg/nix-processmgmt/tree/s6-rc

In addition to updating all the packages to their latest versions, I have also packaged `s6-linux-init` that depends on newer versions of `execline` and `skalibs`.

I have commit access to Nixpkgs, but since I'm still a relative newbie to `s6`, I'd like the community to take a look at this update first, just to be sure that I don't break anything important.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110381
base-commit: f6a583eeece936a1d917de67194fec4b6c74cf1f
