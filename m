From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapQtAppsHook wraps dylibs in macOS app bundles
Date: Sun, 14 Aug 2022 12:45:55 +0000
Message-ID: <186653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186653
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Noticed during #186425.

`wrapQtAppsHook` looks for ELF/Mach-O files in a list of directories where it only expects to find executables, which includes `$out/Applications` and `$out/*.app`.

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh#L79

While this will help it find executables in paths like `$out/Applications/Example.app/Contents/MacOS/Example`, it unfortunately does not take into consideration the existence of dylibs in paths like `$out/Applications/Example.app/Contents/Frameworks/libExample.dylib`.

In #186425, `communi` installs `libCommuni.dylib` into `$out/Applications/Communi.app/Contents/Frameworks/`. Without disabling the automatic hook execution, `wrapQtAppsHook` will find the Mach-O dylib in that Frameworks path and wrap it, leading to a broken `Communi` executable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `sed -e '/wrapQtApp $out/d' pkgs/applications/networking/irc/communi/default.nix` to remove manual wrapping
2. `nix-build -E 'with import ./. {}; communi.overrideAttrs (oa: {dontWrapQtApps = false;})'` on a Darwin machine to reenable automatic wrapping
3. `file ./result/Applications/Communi.app/Contents/Frameworks/libCommuni.1.dylib` returns that it's a script, `cat` it to see Qt wrapping
4. `./result/Applications/Communi.app/Contents/MacOS/Communi` will fail due to `./result/Applications/Communi.app/Contents/Frameworks/libCommuni.1.dylib` being "too short", because it's not a dylib anymore

### Expected behavior
`wrapQtAppsHook` shouldn't wrap dylibs in macOS app bundles, only in their `Contents/MacOS` subdir.

### Screenshots
Can take one later.

### Additional context
The workaround is to not wrap automatically on Darwin and manually call `wrapQtApp` on just the binary.

### Notify maintainers
Hook doesn't have a maintainer so:
@veprbl, who added Darwin support to it
@milahu, I imagine Qt6 version of the hook is likely affected as well

### Metadata
Not on a Darwin machine rn.

<!--
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
-->

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186653
