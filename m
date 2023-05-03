From: "heinwol" <heinwol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clipboard-jh package: Opening libcbx11.so to look for setX11Clipboard failed, aborting operation
Date: Wed, 03 May 2023 12:06:50 +0000
Message-ID: <229659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229659
X-GitHub-Login: heinwol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The [Clipboard package](https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/tools/misc/clipboard-jh) simply doesn't work for me. The problem seems to be in `cb` binary not being able to find Clipboard's own libraries. When running in debug mode some useful information comes out:

```console
$ ./bin/cb copy "dsds"
✅ Copied text "dsds"
Opening libcbx11.so to look for setX11Clipboard failed, aborting operation
Specific error: libcbx11.so: cannot open shared object file: No such file or directory
Setting X11 clipboard failed, trying Wayland
Opening libcbwayland.so to look for setWaylandClipboard failed, aborting operation
Specific error: libcbwayland.so: cannot open shared object file: No such file or directory
Setting Wayland clipboard failed
profiling:/build:Cannot create directory
profiling:/build/93rzrplx201b09v308sw5r0hwp0q6g6l-source/build/src/gui/CMakeFiles/gui.dir/src/infermime.cpp.gcda:Skip
profiling:/build:Cannot create directory
profiling:/build/93rzrplx201b09v308sw5r0hwp0q6g6l-source/build/src/gui/CMakeFiles/gui.dir/src/utils.cpp.gcda:Skip
profiling:/build:Cannot create directory
profiling:/build/93rzrplx201b09v308sw5r0hwp0q6g6l-source/build/src/gui/CMakeFiles/gui.dir/src/gui.cpp.gcda:Skip
profiling:/build:Cannot create directory
profiling:/build/93rzrplx201b09v308sw5r0hwp0q6g6l-source/build/src/gui/CMakeFiles/gui.dir/src/fork.cpp.gcda:Skip
profiling:/build:Cannot create directory
profiling:/build/93rzrplx201b09v308sw5r0hwp0q6g6l-source/build/src/cb/CMakeFiles/cb.dir/src/clipboard.cpp.gcda:Skip
profiling:/build:Cannot create directory
profiling:/build/93rzrplx201b09v308sw5r0hwp0q6g6l-source/build/src/cb/CMakeFiles/cb.dir/src/actions.cpp.gcda:Skip
profiling:/build:Cannot create directory
profiling:/build/93rzrplx201b09v308sw5r0hwp0q6g6l-source/build/src/cb/CMakeFiles/cb.dir/src/messages.cpp.gcda:Skip
profiling:/build:Cannot create directory
profiling:/build/93rzrplx201b09v308sw5r0hwp0q6g6l-source/build/src/cb/CMakeFiles/cb.dir/src/themes.cpp.gcda:Skip
profiling:/build:Cannot create directory
profiling:/build/93rzrplx201b09v308sw5r0hwp0q6g6l-source/build/src/cb/CMakeFiles/cb.dir/src/x11wl.cpp.gcda:Skip
```

However, those libraries are physically present:
```console
dr-xr-xr-x     - root  1 янв  1970  .
dr-xr-xr-x     - root  1 янв  1970  ├── bin
.r-xr-xr-x  1,0M root  1 янв  1970  │  └── cb
dr-xr-xr-x     - root  1 янв  1970  ├── lib
.r-xr-xr-x  690k root  1 янв  1970  │  ├── libcbwayland.so
.r-xr-xr-x  455k root  1 янв  1970  │  └── libcbx11.so
dr-xr-xr-x     - root  1 янв  1970  └── share
dr-xr-xr-x     - root  1 янв  1970     └── man
dr-xr-xr-x     - root  1 янв  1970        └── man1
.r--r--r--  1,3k root  1 янв  1970           └── cb.1.gz
```

I also tried to modify `LD_LIBRARY_PATH` to point to the lib directory, that didn't help either.

### Steps To Reproduce
1. Try to do literally anything with `cb`, like copy and paste something.

### Notify maintainers

Notifying @dit7ya as they are a maintainer.

### Metadata

clipboard-jh version: 0.6.0, [commit](https://github.com/NixOS/nixpkgs/commit/eb374d7bae42d185422d7f4bbcd4ed0a5f048e10).

Xorg, KDE Plasma

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.108, NixOS, 23.05 (Stoat), 23.05pre478022.d6b863fd9b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos, nixos-stable-22.11, nixos-unstable"`
 - channels(heinwol): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229659
