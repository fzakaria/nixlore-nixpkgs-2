From: "nicholascioli" <nicholascioli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscodium missing libwayland-cursor.so.0
Date: Wed, 21 Dec 2022 17:55:09 +0000
Message-ID: <207129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207129
X-GitHub-Login: nicholascioli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running codium version 1.74.1 (13a0ba2641013eb7486bd33a6fa1f0b693177836) on Wayland, codium fails to open with the following error message:

```console
[user@system:~]$ NIXOS_OZONE_WL=1 codium --verbose
Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
[8754:1221/124410.115889:ERROR:wayland_connection.cc(154)] Failed to load libwayland-cursor.so.0.
[8754:1221/124410.115913:ERROR:ozone_platform_wayland.cc(226)] Failed to initialize Wayland platform
[8754:1221/124410.115917:ERROR:env.cc(226)] The platform failed to initialize.  Exiting.
The futex facility returned an unexpected error code.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Initialize a wayland environment
2. Get codium from the latest nixpkgs using `nix shell nixpkgs#codium`
2. Run codium in wayland with verbose messaging: `NIXOS_OZONE_WL=1 codium --verbose`

### Expected behavior
Codium opens without issue.

### Additional Context
This may affect regular vscode as well, as it seems to stem from electron. Here's some more context as to the need for that dependency.

```console
# Doesn't seem like electron depends on libwayland-cursor.so.0 directly
[user@system:~]$ ldd /nix/store/3l64dviaz7i25slh868z467g08fpiiqw-vscodium-1.74.1.22349/lib/vscode/codium  | grep cursor
	libXcursor.so.1 => /nix/store/ib4av8117pkz33hjxjfmp6s7qr8i063b-libXcursor-1.2.0/lib/libXcursor.so.1 (0x00007fdb359b1000)

# But it is present in the strings of the executable
[user@system:~]$ strings /nix/store/3l64dviaz7i25slh868z467g08fpiiqw-vscodium-1.74.1.22349/lib/vscode/codium | grep wayland-cursor
libwayland-cursor.so.0
Failed to load libwayland-cursor.so.0.
```

I have found that if you add the libwayland folder to the LD path, then codium opens without issue:
```console
[user@system:~]$ LD_LIBRARY_PATH="/nix/store/fs8vvfl6jgvzrjbgzbc7ysp1byw3n0w4-wayland-1.21.0/lib/:$LD_LIBRARY_PATH" NIXOS_OZONE_WL=1 codium --verbose
...
```

### Notify maintainers
@Synthetica9 @turion @bobby285271 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.83, NixOS, 23.05 (Stoat), 23.05.20221218.04f574a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207129
