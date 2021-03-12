From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/hledger-web: add stateDir, use own user, fix ExecStart
Date: Fri, 12 Mar 2021 22:03:02 +0000
Message-ID: <116107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116107
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This allows for shared hledger installations, where the web interface is available via network and multiple user share a SSH access to the hledger user.

Also added `--serve` to the CLI options, as hledger-web tries to open a webbrowser otherwise:

`hledger-web: xdg-open: rawSystem: runInteractiveProcess: exec: does not exist (No such file or directory)`

###### Things done

- Added dedicated user. I chose `hledger` over `hledger-web`, is this should be useful for users of Hledger in general, not only hledger-web.
- Added `cfg.stateDir`
- Added myself as maintainer.
- Set `cfg.capabilities` as booleans, as I messed with shell escaping for too long and this seems more adequate to me.

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116107
base-commit: 71c55e53d7a6921ee1646e6585b65270600939ab
