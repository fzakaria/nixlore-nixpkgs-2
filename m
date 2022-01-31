From: "K0-RR" <K0-RR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam crashes on launch
Date: Mon, 31 Jan 2022 15:55:26 +0000
Message-ID: <157533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157533
X-GitHub-Login: K0-RR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
[nacia@nixos:~]$ steam
steam.sh[2500]: Running Steam on nixos 21.11 64-bit
steam.sh[2500]: STEAM_RUNTIME has been set by the user to: /steamrt
steam.sh[2500]: Can't find 'steam-runtime-check-requirements', continuing anyway
max open descriptors set to 9216
[2022-01-31 14:17:20] Startup - updater built Jan 16 2022 17:34:43
Installing breakpad exception handler for appid(steam)/version(1642451672)
libGL error: MESA-LOADER: failed to open iris: /run/opengl-driver-32/lib/dri/iris_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
libGL error: failed to load driver: iris
libGL error: MESA-LOADER: failed to open swrast: /run/opengl-driver-32/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
libGL error: failed to load driver: swrast
SteamUpdateUI: An X Error occurred
X Error of failed request:  BadValue (integer parameter out of range for operation)
Major opcode of failed request:  149 (GLX)
Minor opcode of failed request:  3 (X_GLXCreateContext)
Value in failed request:  0x0
Serial number of failed request:  40
xerror_handler: X failed, continuing
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2022-01-31 14:17:21] Loading cached metrics from disk (/home/nacia/.local/share/Steam/package/steam_client_metrics.bin)
[2022-01-31 14:17:21] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2022-01-31 14:17:21] Using the following download hosts for Public, Realm steamglobal
[2022-01-31 14:17:21] 1. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
Installing breakpad exception handler for appid(steam)/version(1642451672)
[2022-01-31 14:17:21] Checking for update on startup
[2022-01-31 14:17:21] Checking for available updates...
[2022-01-31 14:17:21] Downloading manifest: http://media.steampowered.com/client/steam_client_ubuntu12
Installing breakpad exception handler for appid(steam)/version(1642451672)
[2022-01-31 14:17:21] Download skipped: /client/steam_client_ubuntu12 version 1642451672, installed version 1642451672, existing pending version 0
[2022-01-31 14:17:21] Nothing to do
[2022-01-31 14:17:21] Verifying installation...
[2022-01-31 14:17:21] Performing checksum verification of executable files
[2022-01-31 14:17:23] Verification complete
Loaded SDL version 2.0.20-7009179
libGL error: MESA-LOADER: failed to open iris: /run/opengl-driver-32/lib/dri/iris_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
libGL error: failed to load driver: iris
libGL error: MESA-LOADER: failed to open swrast: /run/opengl-driver-32/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
libGL error: failed to load driver: swrast
Steam: An X Error occurred
X Error of failed request:  BadMatch (invalid parameter attributes)
Major opcode of failed request:  149
Serial number of failed request:  41
xerror_handler: X failed, continuing
crash_20220131141723_4.dmp[2625]: Uploading dump (out-of-process)
/tmp/dumps/crash_20220131141723_4.dmp
/home/nacia/.local/share/Steam/steam.sh: line 794:  2593 Segmentation fault      (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"

[nacia@nixos:~]$ crash_20220131141723_4.dmp[2625]: Finished uploading minidump (out-of-process): success = yes
crash_20220131141723_4.dmp[2625]: response: CrashID=bp-eb532a48-e45d-4179-9b8c-e2dd52220131
crash_20220131141723_4.dmp[2625]: file ''/tmp/dumps/crash_20220131141723_4.dmp'', upload yes: ''CrashID=bp-eb532a48-e45d-4179-9b8c-e2dd52220131''
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install steam and try to run (from terminal)

### Notify maintainers
@jagajaga 
@jonringer 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(nacia): `""`
 - channels(root): `"nixos-21.11.335481.604c44137d9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157533
