From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/plasma5: add kwinPackage option and kwin-lowlatency package
Date: Sun, 10 Jan 2021 23:32:22 +0000
Message-ID: <108987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108987
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is my attempt at https://github.com/NixOS/nixpkgs/pull/101041, since the original PR has not been updated in a while. It introduces an option `services.xserver.desktopManager.plasma5.kwinPackage` and a new package `kwin-lowlatency`.

I've done some basic testing to make sure it works and have tried to make sure it adheres to style/naming conventions used across Nixpkgs and NixOS. However, I'm still new to contributing, and so any feedback (including nitpicks) would be appreciated.

###### Things to consider

- Is it worth having an option for this? `kwin-lowlatency` is fairly popular, but [recent changes to KWin](https://invent.kde.org/plasma/kwin/-/merge_requests/507) might make it obsolete soon (or not, I have no idea). Other KWin forks (e.g. [KWinFT](https://gitlab.com/kwinft/kwinft)) also exist, but I don't know how popular they are.
- Is this a good name for the option? Other ideas include `kwin.package` or even just `kwin`, but `kwinPackage` seemed the most obvious to me.
- Is there a good way to ensure that `kwin-lowlatency` is updated when regular `kwin` (and the rest of Plasma) is? I thought maybe it could be marked as broken if its version doesn't match the Plasma version, but I couldn't find a nice way to get the Plasma version.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108987
base-commit: 5eedbd86f43edafa4f761546401b3b2fc7e9d34c
