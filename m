From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] steam: fix paradox launchers, and electron apps
Date: Wed, 09 Dec 2020 02:48:14 +0000
Message-ID: <106409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106409
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Got tired of the paradox launcher failing to start correctly, preventing me from playing CK III whenever I want.

expanded the options passed to buildFHSUserEnvBubblewrap to allow for unsharing certain pieces, the defaults reflect the previous code. But allows for ipc to be passed through which allows for certain applications to render better.

cc @mweinelt

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
https://github.com/NixOS/nixpkgs/pull/106409
37 packages built:
Sylk android-studio androidStudioPackages.beta androidStudioPackages.canary androidStudioPackages.dev deltachat-electron devdocs-desktop electronplayer irccloud joplin-desktop keeweb kodiPlugins.steam-launcher ledger-live-desktop lunar-client lutris lutris-free marktext minetime molotov mycrypto notable nuclear p3x-onenote plexamp runwayml ssb-patchwork standardnotes station steam steam-run steam-run-native steamcmd timeular tusk unityhub wootility zettlr
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106409
base-commit: 09a757ddf49f4d657ce34ed0765ace27033a7121
