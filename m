From: "vahnrr" <vahnrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mullvad-vpn has a hardcoded path for the GUI autostart.
Date: Mon, 15 Mar 2021 10:55:06 +0000
Message-ID: <116401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116401
X-GitHub-Login: vahnrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In [*mullvadvpn-app/gui/src/main/autostart.ts*](https://github.com/mullvad/mullvadvpn-app/blob/38fedbc486fff7c470278859e972bfbd3b085399/gui/src/main/autostart.ts#L35), the path */usr/share/applications* is hardcoded, the only way to change it would be to patch the `mullvad-vpn` package. However, from [*nixpkgs/pkgs/applications/networking/mullvad-vpn/default.nix*](https://github.com/NixOS/nixpkgs/blob/266dc8c3d052f549826ba246d06787a219533b8f/pkgs/applications/networking/mullvad-vpn/default.nix#L47) I see that the Debian package is used, so fixing this in the source code would require not to use a binary version (I guess).

**To Reproduce**
Steps to reproduce the behavior (tested with the package from the `nixos-20.09.3346.4d0ee90c6e2` channel):
1. Open the GUI client using the `mullvad-vpn` command
2. Enable `Settings > Preferences > Launch app on start-up`
3. Notice the following error be thrown in the console: `[<date> <time>][error] Failed to check autostart file: ENOENT: no such file or directory, access '/home/<username>/.config/autostart/mullvad-vpn.desktop'`

**Expected behavior**
The autostart file is properly symlinked to the `mullvad-vpn` nix store package.

**Additional context**
I found a dirty fix for this issue, enable the `auto-start` preference and run:
```sh
ln -sf "$(realpath /run/current-system/sw/share/applications/mullvad-vpn.desktop)" "$HOME/.config/autostart/mullvad-vpn.desktop"
```
However, note that disabling this preference will replace the symlink with the one throwing the error.

**Notify maintainers**
@Br1ght0ne @ymarkus

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.18-hardened1, NixOS, 20.09.3346.4d0ee90c6e2 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-20.09.3346.4d0ee90c6e2, nixos-unstable-21.05pre273435.0aeba64fb26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
attribute:
- mullvad-vpn
module:
- services.mullvad-vpn.enable
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116401
