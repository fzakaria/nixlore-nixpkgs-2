From: "hazeycode" <hazeycode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to launch
Date: Sun, 18 Sep 2022 20:28:05 +0000
Message-ID: <191847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191847
X-GitHub-Login: hazeycode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Steam fails to launch. strace output:

```console
...
Loaded SDL version 2.25.0-7450656
libGL error: MESA-LOADER: failed to open radeonsi: /lib32/libc.so.6: version `GLIBC_2.34' not found (required by /run/opengl-driver-32/lib/dri/radeonsi_dri.so) (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open radeonsi: /lib32/libc.so.6: version `GLIBC_2.34' not found (required by /run/opengl-driver-32/lib/dri/radeonsi_dri.so) (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open swrast: /lib32/libc.so.6: version `GLIBC_2.34' not found (required by /run/opengl-driver-32/lib/dri/swrast_dri.so) (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
libGL error: failed to load driver: swrast
Steam: An X Error occurred
X Error of failed request:  BadMatch (invalid parameter attributes)
Major opcode of failed request:  152
Serial number of failed request:  50
xerror_handler: X failed, continuing
crash_20220918212447_4.dmp[47394]: Uploading dump (out-of-process)
/tmp/dumps/crash_20220918212447_4.dmp
/home/chris/.local/share/Steam/steam.sh: line 796: 47388 Segmentation fault      (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"
)    = 1 ([{fd=3, revents=POLLIN}])
read(3, "\21\0\0\0\0\0\0\0\1\0\0\0\274\270\0\0\350\3\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 128) = 128
wait4(-1, [{WIFEXITED(s) && WEXITSTATUS(s) == 0}], WNOHANG, NULL) = 47292
exit_group(0)                           = ?
+++ exited with 0 +++
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install steam using method described in docs (https://nixos.wiki/wiki/Steam)
2. Try to run steam client. i.e. `strace steam`

### Expected behavior
Steam starts and presents GUI

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.8, NixOS, 22.05 (Quokka), 22.05.3117.f21492b4132`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05.3117.f21492b4132"`
 - channels(chris): `"home-manager-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191847
