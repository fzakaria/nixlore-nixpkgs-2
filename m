From: "nesnera" <nesnera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: glXChooseVisual failed
Date: Wed, 01 Feb 2023 14:13:17 +0000
Message-ID: <213983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213983
X-GitHub-Login: nesnera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Starting steam fails with the error "glXChooseVisual failed"

### Steps To Reproduce
Try to run installed steam

### Expected behavior
Working application ;)

### Screenshots
--

### Additional context

CLI output
```
$ steam 
steam.sh[102224]: Running Steam on nixos 22.11 64-bit
steam.sh[102224]: STEAM_RUNTIME is enabled automatically
setup.sh[102304]: Steam runtime environment up-to-date!
run.sh[102316]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[102224]: Steam client's requirements are satisfied
[2023-02-01 15:03:58] Startup - updater built Dec 15 2022 21:26:49
[2023-02-01 15:03:58] Startup - Steam Client launched with: '/home/ln/.local/share/Steam/ubuntu12_32/steam'
Installing breakpad exception handler for appid(steam)/version(1674790765)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2023-02-01 15:03:58] Loading cached metrics from disk (/home/ln/.local/share/Steam/package/steam_client_metrics.bin)
[2023-02-01 15:03:58] Failed to load cached hosts file (File 'update_hosts_cached.vdf' not found), using defaults
[2023-02-01 15:03:58] Using the following download hosts for Public, Realm steamglobal
[2023-02-01 15:03:58] 1. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
Installing breakpad exception handler for appid(steam)/version(1674790765)
[2023-02-01 15:03:58] Checking for update on startup
[2023-02-01 15:03:58] Checking for available updates...
[2023-02-01 15:03:58] Downloading manifest: http://media.steampowered.com/client/steam_client_ubuntu12
[2023-02-01 15:03:59] Manifest download: send request
Installing breakpad exception handler for appid(steam)/version(1674790765)
[2023-02-01 15:03:59] Manifest download: waiting for download to finish
[2023-02-01 15:03:59] Manifest download: finished
[2023-02-01 15:03:59] Download skipped: /client/steam_client_ubuntu12 version 1674790765, installed version 1674790765, existing pending version 0
[2023-02-01 15:03:59] Nothing to do
[2023-02-01 15:03:59] Verifying installation...
[2023-02-01 15:03:59] Performing checksum verification of executable files
[2023-02-01 15:04:02] Verification complete
Loaded SDL version 2.27.0-p7692409
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf6c8d790
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf6c8c060
Installing breakpad exception handler for appid(steam)/version(1674790765)
steamwebhelper.sh[102344]: Runtime for steamwebhelper: defaulting to /home/ln/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[102344]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
glXChooseVisual failed
glXChooseVisual failedsrc/steamUI/Main.cpp (395) : Assertion Failed: Error: glXChooseVisual failed
src/steamUI/Main.cpp (395) : Assertion Failed: Error: glXChooseVisual failed
Installing breakpad exception handler for appid(steam)/version(1674790765)
assert_20230201150403_7.dmp[102368]: Uploading dump (out-of-process)
/tmp/dumps/assert_20230201150403_7.dmp
assert_20230201150403_7.dmp[102368]: Finished uploading minidump (out-of-process): success = yes
assert_20230201150403_7.dmp[102368]: response: CrashID=bp-1deebf1c-9b48-468a-8926-d48f32230201
assert_20230201150403_7.dmp[102368]: file ''/tmp/dumps/assert_20230201150403_7.dmp'', upload yes: ''CrashID=bp-1deebf1c-9b48-468a-8926-d48f32230201''
crash_20230201150408_8.dmp[102413]: Uploading dump (out-of-process)
/tmp/dumps/crash_20230201150408_8.dmp
/home/ln/.local/share/Steam/steam.sh: line 798: 102339 Segmentation fault      (core dumped) "$STEAMROOT/$STEAMEXEPATH" "$@"
```
### Notify maintainers
@jagajaga, @jonringer

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8, NixOS, 22.11 (Raccoon), 22.11.2028.def9e420d27`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixpkgs-unstable"`
 - channels(ln): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213983
