From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thunar with plugins fails to install
Date: Sun, 25 Oct 2020 13:11:57 +0000
Message-ID: <101647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101647
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cannot install thunar with any plugins enabled.

**To Reproduce**
Steps to reproduce the behavior:
1. Define thunar with a plugin:
```nix
  thunar = with pkgs; xfce.thunar.override {
    thunarPlugins = [
      xfce.thunar-archive-plugin
    ];
  };
```
2. Try to install it
3. Get a permission denied error

```
building '/nix/store/9xhpc83km2mz0mmh5gy5zlh1ayq1yvwl-thunar-with-plugins-1.8.15.drv'...
rm: cannot remove '/nix/store/4qivz0s1mm26l0cjlinf0lycnh1adxan-thunar-with-plugins-1.8.15/lib/systemd/user/thunar.service': Permission denied
builder for '/nix/store/9xhpc83km2mz0mmh5gy5zlh1ayq1yvwl-thunar-with-plugins-1.8.15.drv' failed with exit code 1
```

**Expected behavior**
It should install successfully as it was working until recently. Unfortunately after git blaming xfce/thunar files I haven't found anything that has changed recently that could explain the regression.

**Additional context**
The problem seems to be happening [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/xfce/core/thunar/wrapper.nix#L17) while trying to delete the file "lib/systemd/user/thunar.service". I've changed that post build hook to do an `ls -la` on those files and it seems that the `thunar.service` file is owned by `nobody:nogroup`, whereas the remaining files (for which it works) are owned by `nixbld:nixbld`.

```
-r--r--r-- 1 nobody nogroup 326 Jan  1  1970 /nix/store/4qivz0s1mm26l0cjlinf0lycnh1adxan-thunar-with-plugins-1.8.15/lib/systemd/user/thunar.service
lrwxrwxrwx 1 nixbld nixbld 108 Oct 22 21:50 /nix/store/4qivz0s1mm26l0cjlinf0lycnh1adxan-thunar-with-plugins-1.8.15/share/dbus-1/services/org.xfce.FileManager.service -> /nix/store/9706hz9m7vhgfny7xa80cinzys2r8v7z-thunar-1.8.15/share/dbus-1/services/org.xfce.FileManager.service
lrwxrwxrwx 1 nixbld nixbld 116 Oct 22 21:50 /nix/store/4qivz0s1mm26l0cjlinf0lycnh1adxan-thunar-with-plugins-1.8.15/share/dbus-1/services/org.xfce.Thunar.FileManager1.service -> /nix/store/9706hz9m7vhgfny7xa80cinzys2r8v7z-thunar-1.8.15/share/dbus-1/services/org.xfce.Thunar.FileManager1.service
lrwxrwxrwx 1 nixbld nixbld 103 Oct 22 21:50 /nix/store/4qivz0s1mm26l0cjlinf0lycnh1adxan-thunar-with-plugins-1.8.15/share/dbus-1/services/org.xfce.Thunar.service -> /nix/store/9706hz9m7vhgfny7xa80cinzys2r8v7z-thunar-1.8.15/share/dbus-1/services/org.xfce.Thunar.service
rm: cannot remove '/nix/store/4qivz0s1mm26l0cjlinf0lycnh1adxan-thunar-with-plugins-1.8.15/lib/systemd/user/thunar.service': Permission denied
```

**Notify maintainers**
@worldofpeace @romildo 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.1-zen1, NixOS, 21.03.git.be1a6451bc6M (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre248170.007126eef72"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: xfce.thunar
# a list of nixos modules affected by the problem
module: xfce
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101647
