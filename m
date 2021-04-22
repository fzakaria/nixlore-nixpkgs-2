From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop from nixos-unstable can't open links
Date: Thu, 22 Apr 2021 15:52:00 +0000
Message-ID: <120228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120228
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I click any link in, e.g., a chat message in the current `element-desktop` from `nixos-unstable`, the link won't open.
Doing the same in the version from `nixos-20.09` works, and opens the browser as expected.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix run nixpkgs/nixos-unstable#element-desktop`
2. Click any link
3. Nothing happens, i.e., no browser is opened.

**Expected behavior**
The clicked link should open in my webbrowser.

**Screenshots**
Not applicable.

**Additional context**
Running from terminal outputs a crash in `gio` for me:
```console
/run/current-system/sw/bin/xdg-open: line 651: 30683 Segmentation fault      (core dumped) gio open "$1"
```
Debugging this a bit, "$1" seems to just be the url, and `gio open <url>` works fine, so no idea what's going wrong.

**Notify maintainers**
@Ma27 @pacien @fadenb @mguentner @Ekleog @Ralith

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix run nixpkgs/nixos-unstable#nix-info -- -m
warning: warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:9:

            1| (import <nixpkgs> {}).system
             |         ^
 - system: `0`
 - host os: `Linux 5.4.109, NixOS, 20.09.20210421.5c0e6a8 (Nightingale)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `""`
 - channels(felix): `""`
warning: warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:1:

            1| <nixpkgs>
             | ^
 - nixpkgs: `0`

$ nix-channel --list
nixpkgs https://nixos.org/channels/nixos-20.09
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: element-desktop
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120228
