From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to open
Date: Fri, 17 Mar 2023 17:52:08 +0000
Message-ID: <221698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221698
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Steam fails to open

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run steam

### Expected behavior
Steam runs

### Logs

Show
```
steam.sh[155370]: Running Steam on nixos 22.11 64-bit
steam.sh[155370]: STEAM_RUNTIME is enabled automatically
setup.sh[155450]: Steam runtime environment up-to-date!
run.sh[155462]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[155370]: Steam client's requirements are satisfied
Installing breakpad exception handler for appid(steam)/version(1679012938)/tid(155485)
Installing breakpad exception handler for appid(steam)/version(1679012938)/tid(155486)
Installing breakpad exception handler for appid(steam)/version(1679012938)/tid(155487)
Loaded SDL version 3.0.0-1117-g727c7d4e2
GetWin32Stats: display was not open yet, good
steamwebhelper.sh[155523]: Runtime for steamwebhelper: defaulting to /home/aroun/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[155523]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
Installing breakpad exception handler for appid(steam)/version(1679012938)/tid(155528)
[2023-03-17 23:10:21] Startup - updater built Mar 16 2023 22:42:29
[2023-03-17 23:10:21] Startup - Steam Client launched with: '/home/aroun/.local/share/Steam/ubuntu12_32/steam'
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2023-03-17 23:10:21] Loading cached metrics from disk (/home/aroun/.local/share/Steam/package/steam_client_metrics.bin)
[2023-03-17 23:10:21] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2023-03-17 23:10:21] Using the following download hosts for Public, Realm steamglobal
[2023-03-17 23:10:21] 1. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
[2023-03-17 23:10:21] Checking for update on startup
[2023-03-17 23:10:21] Checking for available updates...
[2023-03-17 23:10:21] Downloading manifest: http://media.steampowered.com/client/steam_client_ubuntu12
[2023-03-17 23:10:21] Manifest download: send request
[2023-03-17 23:10:22] Manifest download: waiting for download to finish
[2023-03-17 23:10:22] Manifest download: finished
[2023-03-17 23:10:22] Download skipped: /client/steam_client_ubuntu12 version 1679012938, installed version 1679012938, existing pending version 0
[2023-03-17 23:10:22] Nothing to do
[2023-03-17 23:10:22] Verifying installation...
[2023-03-17 23:10:22] Performing checksum verification of executable files
[2023-03-17 23:10:23] Verification complete
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf60be790
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf60bd060
glXChooseVisual failed
glXChooseVisual failedsrc/steamUI/Main.cpp (425) : Assertion Failed: Error: glXChooseVisual failed
src/steamUI/Main.cpp (425) : Assertion Failed: Error: glXChooseVisual failed
Installing breakpad exception handler for appid(steam)/version(1679012938)/tid(155485)
assert_20230317231025_7.dmp[155558]: Uploading dump (out-of-process)
/tmp/dumps/assert_20230317231025_7.dmp
crash_20230317231025_8.dmp[155582]: Uploading dump (out-of-process)
/tmp/dumps/crash_20230317231025_8.dmp
/home/aroun/.local/share/Steam/steam.sh: line 798: 155485 Segmentation fault      (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"
crash_20230317231025_8.dmp[155582]: Finished uploading minidump (out-of-process): success = no
assert_20230317231025_7.dmp[155558]: Finished uploading minidump (out-of-process): success = no
crash_20230317231025_8.dmp[155582]: error: Peer certificate cannot be authenticated with given CA certificates
crash_20230317231025_8.dmp[155582]: file ''/tmp/dumps/crash_20230317231025_8.dmp'', upload no: ''Peer certificate cannot be authenticated with given CA certificates''
assert_20230317231025_7.dmp[155558]: error: Peer certificate cannot be authenticated with given CA certificates
assert_20230317231025_7.dmp[155558]: file ''/tmp/dumps/assert_20230317231025_7.dmp'', upload no: ''Peer certificate cannot be authenticated with given CA certificates''
```
### Dumps
[dumps.zip](https://github.com/NixOS/nixpkgs/files/11004251/dumps.zip)

### Notify maintainers

@jagajaga @jonringer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.102, NixOS, 22.11 (Raccoon), 22.11.3184.9b8e5abb183`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(aroun): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221698
