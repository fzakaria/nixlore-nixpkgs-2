From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jetbrains: set JDK for newer JetBrains Client versions
Date: Thu, 17 Aug 2023 08:06:28 +0000
Message-ID: <249699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249699
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is a follow-up to 2b387a08ccd110210d9594f142bb30c3ef45bda2 (#195132). It seems that the corresponding environment variable containing the JDK path has changed in the newest JetBrains Client update.

Here are the relevant parts of JetBrains' launch scripts (both downloaded by the Gateway application):

#### Version 231

`~/.cache/JetBrains/JetBrainsClientDist/JetBrainsClient-231.9225.16.tar.gz-dac85b49af.ide.d/JetBrainsClient-231.9225.16/bin/jetbrains_client.sh`:
```sh
# ---------------------------------------------------------------------
# Locate a JRE installation directory command -v will be used to run the IDE.
# Try (in order): $JETBRAINSCLIENT_JDK, .../jetbrains_client.jdk, .../jbr, $JDK_HOME, $JAVA_HOME, "java" in $PATH.
# ---------------------------------------------------------------------
JRE=""

# shellcheck disable=SC2154
if [ -n "$JETBRAINSCLIENT_JDK" ] && [ -x "$JETBRAINSCLIENT_JDK/bin/java" ]; then
  JRE="$JETBRAINSCLIENT_JDK"
fi
```
#### Version 232

`~/.cache/JetBrains/JetBrainsClientDist/JetBrainsClient-232.8660.185.tar.gz-7fa3e49d2f.ide.d/JetBrainsClient-232.8660.185/bin/jetbrains_client.sh`:
```sh
# ---------------------------------------------------------------------
# Locate a JRE installation directory command -v will be used to run the IDE.
# Try (in order): $JETBRAINS_CLIENT_JDK, .../jetbrains_client.jdk, .../jbr, $JDK_HOME, $JAVA_HOME, "java" in $PATH.
# ---------------------------------------------------------------------
JRE=""

# shellcheck disable=SC2154
if [ -n "$JETBRAINS_CLIENT_JDK" ] && [ -x "$JETBRAINS_CLIENT_JDK/bin/java" ]; then
  JRE="$JETBRAINS_CLIENT_JDK"
fi
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/249699
base-commit: 9caacb47211788c37bdd44a12631c734a2f028e8
