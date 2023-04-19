From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xpra: fails to load xinerama because libfakeXinerama path differs
Date: Wed, 19 Apr 2023 22:34:14 +0000
Message-ID: <227154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227154
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Several applications (including *xterm*) log errors relating to *libfakeXinerama* not being found.

**Note**: this issue *was* phrased different, this error happened to be a red herring, but it's still an issue with corresponding fix.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `xpra start --start-child=xterm ssh://example.com/:10`¹

¹: my actual command line is this one, but the other options are merely for usability (i.e. closing the session properly instead of leaving dangling servers running):

```bash
xpra start --ssh ssh --exit-with-client --exit-with-children --encoding=vp9 --pulseaudio=off --printing=off --mdns=off --webcam=off --opengl=on --dbus-proxy=off --daemon=no --start-child=xterm ssh://example.com/:10
```

### Expected behavior
xterm runs normally.

### Actual behaviour
Many error messages like these are being logged:
```text
ERROR: ld.so: object '/nix/store/hwksi3xsc2vfm9km18j57qsvj221093a-libfakeXinerama-0.1.0/lib/libfakeXinerama.so.1' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
```

### Additional context
The file is used as follows:

https://github.com/NixOS/nixpkgs/blob/066034f8d39fb70f1f8bbb236250591f48a40fe4/pkgs/tools/X11/xpra/fix-paths.patch#L34

The file is created as follows:

https://github.com/NixOS/nixpkgs/blob/066034f8d39fb70f1f8bbb236250591f48a40fe4/pkgs/tools/X11/xpra/libfakeXinerama.nix#L20-L23

Note that *libfakeXinerama.so.1* is invalid while *libfakeXinerama.so.1.0* or *libXinerama.so.1* would be valid.

### Notify maintainers

- @offlinehacker
- @numinit 
- @mvnetbiz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.104, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11.3184.9b8e5abb183"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227154
