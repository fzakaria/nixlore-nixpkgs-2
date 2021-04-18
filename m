From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-control-center installed brakes wayland programs
Date: Sun, 18 Apr 2021 03:10:41 +0000
Message-ID: <119769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119769
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If gnome-control-center is installed on my Arch system, all wayland programs installed via Nix fails to start giving the following error:

```
GLib-GIO-ERROR **: 00:02:57.432: Settings schema 'org.gnome.settings-daemon.plugins.xsettings' does not contain a key named 'antialiasing'
zsh: trace trap (core dumped)
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install gnome-control-center on Arch
2. Run some wayland program from nixpkgs. Example: `nix run nixpkgs.wofi -c wofi --show run`
3. See above error.
4. Uninstall gnome-control-center and repeat step 2.
5. See no errors.

**Expected behavior**
I don't know what to expect honestly, as I keep pacman installed packages to a minimum, but didn't knew that having that package installed made that error happens and for what reason it does.


**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.13-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(pablo): `"home-manager, nixpkgs-21.05pre282987.294d1925af6"`
 - channels(root): `"nixpkgs-21.05pre282987.294d1925af6, nixos-20.09.3827.389249fa9b3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119769
