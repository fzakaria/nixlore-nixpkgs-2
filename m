From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireshark: compile with QT_NO_DEBUG to avoid depending on qt*-dev
Date: Sun, 14 Jun 2020 03:01:10 +0000
Message-ID: <90277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90277
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Before:
```
$ nix path-info -Sh /nix/store/arcw7029w14lrv9l8mpqib3sncza3nah-wireshark-qt-3.2.4
/nix/store/arcw7029w14lrv9l8mpqib3sncza3nah-wireshark-qt-3.2.4	   1.1G
```
After:
```
$ nix path-info -Sh /nix/store/c86nls44m73rcz5lq3jf4l2hr5sj9l10-wireshark-qt-3.2.4
/nix/store/c86nls44m73rcz5lq3jf4l2hr5sj9l10-wireshark-qt-3.2.4	 463.1M
```
Note that qt5's mkDerivation does the same thing automatically. However, wireshark is built as both a Qt and a non-Qt package in nixpkgs right now (wireshark-cli) and I couldn't find an easy way to refactor and use libsForQt5.callPackage. So instead I just cherry-picked the QT_NO_DEBUG part.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90277
base-commit: eb62c7edc8fe007a0e2cfa408ddb74b4f6a9bbd1
