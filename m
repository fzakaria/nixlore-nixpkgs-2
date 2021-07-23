From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some (all?) GTK applications make ~10k openat(...) syscalls for icons on startup
Date: Fri, 23 Jul 2021 02:35:56 +0000
Message-ID: <131159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131159
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
GTK applications (reproduced with `numberstation` and `gnome-podcasts`) each make ~10k `openat(...)` syscalls for hicolor icons. This makes application startup slow, essentially on devices with slow I/O.

**To Reproduce**
Steps to reproduce the behavior:
1. strace numberstation 2> strace.log
2. Wait for numberstation to load, then exit numberstation.
2. `wc -l strace.log`: 32k
2. `grep -c hicolor strace.log`: 12k calls

**Expected behavior**
I expect numberstation to make ~1-100 openat calls for hicolor icons: the index, and the icons themselves.

**Actual behaviour**
numberstation makes 12k openat calls for hicolor icons.

**Additional context**

I'm running GNOME, and have:
```
    environment.systemPackages = with pkgs; [ hicolor-icon-theme ];
    gtk.iconCache.enable = true;
```

```
$ ls -lah /run/current-system/sw/share/icons/hicolor
total 32K
dr-xr-xr-x 1 root root  250 Jan  1  1970 .
dr-xr-xr-x 1 root root 3.2K Jan  1  1970 ..
dr-xr-xr-x 1 root root   26 Jan  1  1970 1024x1024
dr-xr-xr-x 1 root root  184 Jan  1  1970 128x128
dr-xr-xr-x 1 root root  184 Jan  1  1970 16x16
lrwxrwxrwx 1 root root   95 Jan  1  1970 192x192 -> /nix/store/gg5mwbd3ngfawa96hk80q8h2yfc3fs6w-hicolor-icon-theme-0.17/share/icons/hicolor/192x192
dr-xr-xr-x 1 root root  184 Jan  1  1970 22x22
dr-xr-xr-x 1 root root  184 Jan  1  1970 24x24
dr-xr-xr-x 1 root root  184 Jan  1  1970 256x256
dr-xr-xr-x 1 root root  184 Jan  1  1970 32x32
lrwxrwxrwx 1 root root   93 Jan  1  1970 36x36 -> /nix/store/gg5mwbd3ngfawa96hk80q8h2yfc3fs6w-hicolor-icon-theme-0.17/share/icons/hicolor/36x36
dr-xr-xr-x 1 root root  184 Jan  1  1970 48x48
dr-xr-xr-x 1 root root  184 Jan  1  1970 512x512
dr-xr-xr-x 1 root root  184 Jan  1  1970 64x64
dr-xr-xr-x 1 root root  184 Jan  1  1970 72x72
dr-xr-xr-x 1 root root  184 Jan  1  1970 96x96
-r--r--r-- 1 root root  17K Jan  1  1970 icon-theme.cache
lrwxrwxrwx 1 root root   99 Jan  1  1970 index.theme -> /nix/store/gg5mwbd3ngfawa96hk80q8h2yfc3fs6w-hicolor-icon-theme-0.17/share/icons/hicolor/index.theme
dr-xr-xr-x 1 root root  184 Jan  1  1970 scalable
dr-xr-xr-x 1 root root    8 Jan  1  1970 symbolic
```

**Notify maintainers**
@romildo @jtojnar

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.44, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131159
