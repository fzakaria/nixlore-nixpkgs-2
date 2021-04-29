From: "1ctinus" <1ctinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XFCE dockbarx plugin fails due to a missing library
Date: Thu, 29 Apr 2021 01:03:59 +0000
Message-ID: <121104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121104
X-GitHub-Login: 1ctinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
xfce-dockbarx plugin fails to work due to missing library 'gi'; it shows nothing insdide the xfce panel.
**To Reproduce**
Steps to reproduce the behavior:
1. have xfce installed
2. have xfce.xfce4-dockbarx-plugin and dockbarx installed
3.  add dockbarx to the panel of XFCE
4. kill the xfce panel
5. xfce4-panel to show the error

**Expected behavior**
dockbarx shows up on the menu, with no errors in the terminal, with a taskbar in the panel

**Additional context**
Terminal output:
```
Traceback (most recent call last):
  File "/nix/store/ax2jncy1x3s4r2z1wxgzpxr807678fyn-xfce4-dockbarx-plugin-0.6-5213876/share/xfce4/panel/plugins/.xfce4-dockbarx-plug-wrapped", line 29, in <module>
    import gi
ModuleNotFoundError: No module named 'gi'
Exception ignored in: <dockbarx.log.StdOutWrapper object at 0x7f55acc9e250>
AttributeError: 'StdOutWrapper' object has no attribute 'flush'
Exception ignored in sys.unraisablehook: <built-in function unraisablehook>
AttributeError: 'StdErrWrapper' object has no attribute 'flush'

```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.30, NixOS, 21.05pre284548.1fe6ed37fd9 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre284548.1fe6ed37fd9"`
 - channels(james): `"home-manager, nixos-21.05pre285574.8e4fe32876c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: xfce.xfce4-dockbarx-plugin, dockbarx 
# a list of nixos modules affected by the problem
module: xfce.xfce4-dockbarx-plugin, dockbarx 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121104
