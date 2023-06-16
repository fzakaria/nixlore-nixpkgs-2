From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to launch on unstable
Date: Fri, 16 Jun 2023 15:09:02 +0000
Message-ID: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Steam takes a long time to start and ends up crashing after 30-45 seconds. I initially thought this was related to https://github.com/NixOS/nixpkgs/issues/236561 but I upgraded to latest unstable (this fix is merged into it) and the issue persists. I'm thinking it may have to do with the new UI redesign since there are JS engine errors?

### Additional context
Log:
```
steam.sh[83097]: Running Steam on nixos 23.11 64-bit
steam.sh[83097]: STEAM_RUNTIME is enabled automatically
setup.sh[83175]: Steam runtime environment up-to-date!
run.sh[83187]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[83097]: Steam client's requirements are satisfied
[2023-06-16 11:04:32] Startup - updater built Jun 16 2023 01:41:16
[2023-06-16 11:04:32] Startup - Steam Client launched with: '/home/tristan/.local/share/Steam/ubuntu12_32/steam'
06/16 11:04:32 Init: Installing breakpad exception handler for appid(steam)/version(1686880776)/tid(83210)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2023-06-16 11:04:32] Loading cached metrics from disk (/home/tristan/.local/share/Steam/package/steam_client_metrics.bin)
[2023-06-16 11:04:32] Using the following download hosts for Public, Realm steamglobal
[2023-06-16 11:04:32] 1. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 1000, source = 'update_hosts_cached.vdf'
[2023-06-16 11:04:32] 2. https://cdn.cloudflare.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'update_hosts_cached.vdf'
[2023-06-16 11:04:32] 3. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
[2023-06-16 11:04:32] Checking for update on startup
[2023-06-16 11:04:32] Checking for available updates...
[2023-06-16 11:04:32] Downloading manifest: https://client-update.akamai.steamstatic.com/steam_client_ubuntu12
[2023-06-16 11:04:32] Manifest download: send request
[2023-06-16 11:04:32] Manifest download: waiting for download to finish
[2023-06-16 11:04:33] Manifest download: finished
[2023-06-16 11:04:33] Download skipped: /steam_client_ubuntu12 version 1686880776, installed version 1686880776, existing pending version 0
[2023-06-16 11:04:33] Nothing to do
[2023-06-16 11:04:33] Verifying installation...
[2023-06-16 11:04:33] Performing checksum verification of executable files
[2023-06-16 11:04:33] Verification complete

(process:83210): GLib-GObject-CRITICAL **: 11:04:33.554: g_object_ref: assertion 'G_IS_OBJECT (object)' failed

(process:83210): GLib-GObject-CRITICAL **: 11:04:33.554: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
/nix/store/fac4mci5szyhvjwziqln1c8z4lyzc0z2-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/fac4mci5szyhvjwziqln1c8z4lyzc0z2-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf0a066b0
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf0a04f80
GetWin32Stats: display was not open yet, good
Loaded SDL version 3.0.0-1735-g2e465ae31
GetWin32Stats: display was not open yet, good
ComputeStartupMode: found registry default startup mode: 0
Switching to desktopui, since -vgui was not specified
steamwebhelper.sh[83477]: Runtime for steamwebhelper: defaulting to /home/tristan/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[83477]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
CAppInfoCacheReadFromDiskThread took 135 milliseconds to initialize
src/steamUI/steamuisharedjscontroller.cpp (529) : Failed creating offscreen shared JS context
src/steamUI/steamuisharedjscontroller.cpp (529) : Failed creating offscreen shared JS context
src/steamUI/steamuisharedjscontroller.cpp (529) : Fatal assert; application exiting
src/steamUI/steamuisharedjscontroller.cpp (529) : Fatal assert; application exiting
06/16 11:05:23 Init: Installing breakpad exception handler for appid(steam)/version(1686880776)/tid(83210)
assert_20230616110523_30.dmp[83767]: Uploading dump (out-of-process)
/tmp/dumps/assert_20230616110523_30.dmp
_ExitOnFatalAssert
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
@luna:~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.11 (Tapir), 23.11.20230616.ba43650`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `""`
 - channels(tristan): `""`
 - nixpkgs: `/nix/store/5msxca2cg67cyiwwj0hizw2y2q4a7c57-3kxbx2fvdzsqqy1qqhbnbfqwv2cb1j5h-patched-nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238101
