From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Thu, 27 Apr 2023 20:18:12 +0000
Message-ID: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Issue
It appears that my primary adapter got changed to my secondary card which has no display cable nor drivers loaded (scroll down to https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1526673843) which results in MESA not using any GPU at all (see https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1526635572) after updating the unstable channel?

# Background

Halo Infinite launched successfully with: Mesa 23.0.1 + Proton Experimental (Proton 8.0-1) as well as Proton-GE 7-55 on Hyprland/Wayland with AMDGPU driver.

However, after updating the unstable channel this is no longer the case. My Wayland compositor wasn't updated, just unstable channel.

For reference, changing between different Proton versions yields the same result.

# Logs

**Steam:**
```
$ steam
steam.sh[1504]: Running Steam on nixos 23.05 64-bit
steam.sh[1504]: STEAM_RUNTIME is enabled automatically
setup.sh[1582]: Steam runtime environment up-to-date!
run.sh[1594]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[1504]: Steam client's requirements are satisfied
[2023-04-27 21:48:13] Startup - updater built Apr 27 2023 05:02:46
[2023-04-27 21:48:13] Startup - Steam Client launched with: '/home/me/.local/share/Steam/ubuntu12_32/steam' '-vrdisable'
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1617)
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2023-04-27 21:48:13] Loading cached metrics from disk (/home/me/.local/share/Steam/package/steam_client_metrics.bin)
[2023-04-27 21:48:13] Using the following download hosts for Public, Realm steamglobal
[2023-04-27 21:48:13] 1. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 1000, source = 'update_hosts_cached.vdf'
[2023-04-27 21:48:13] 2. https://cdn.cloudflare.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'update_hosts_cached.vdf'
[2023-04-27 21:48:13] 3. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1691)
[2023-04-27 21:48:13] Checking for update on startup
[2023-04-27 21:48:13] Checking for available updates...
[2023-04-27 21:48:13] Downloading manifest: https://client-update.akamai.steamstatic.com/steam_client_ubuntu12
[2023-04-27 21:48:13] Manifest download: send request
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1692)
[2023-04-27 21:48:13] Manifest download: waiting for download to finish
[2023-04-27 21:48:13] Manifest download: finished
[2023-04-27 21:48:13] Download skipped: /steam_client_ubuntu12 version 1682573004, installed version 1682573004, existing pending version 0
[2023-04-27 21:48:13] Nothing to do
[2023-04-27 21:48:13] Verifying installation...
[2023-04-27 21:48:13] Performing checksum verification of executable files
[2023-04-27 21:48:14] Verification complete
Loaded SDL version 3.0.0-1117-g727c7d4e2
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf63c26b0
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf63c0f80
GetWin32Stats: display was not open yet, good
ComputeStartupMode: found registry default startup mode: 0
steamwebhelper.sh[1765]: Runtime for steamwebhelper: defaulting to /home/me/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1769)
steamwebhelper.sh[1765]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1944)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1945)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1946)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1947)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1958)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1959)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1960)
CAppInfoCacheReadFromDiskThread took 26 milliseconds to initialize
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1961)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1962)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1964)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(1965)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2019)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2020)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2021)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2026)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2032)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2116)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2123)
(steam:1617): Gtk-WARNING **: 21:48:25.473: gtk_disable_setlocale() must be called before gtk_init()
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2231)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2232)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2234)
BRefreshApplicationsInLibrary 1: 0ms
roaming config store loaded successfully - 302 bytes.
migrating temporary roaming config store
GetWin32Stats: restoring previous glx context
ExecCommandLine: "'/home/me/.local/share/Steam/ubuntu12_32/steam' '-vrdisable'"
System startup time: 13.58 seconds
BuildCompleteAppOverviewChange: 266 apps
RegisterForAppOverview 1: 1ms
RegisterForAppOverview 2: 1ms
Steam: An X Error occurred
X Error of failed request:  BadWindow (invalid Window parameter)
Major opcode of failed request:  20 (X_GetProperty)
Resource id in failed request:  0x0
Serial number of failed request:  9
xerror_handler: X failed, continuing
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2484)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2918)
Installing breakpad exception handler for appid(steam)/version(1682573004)/tid(2928)
```
**Launching Halo Infinite**
```
GameAction [AppID 1240440, ActionID 1] : LaunchApp changed task to UnlockingH264 with ""
GameAction [AppID 1240440, ActionID 1] : LaunchApp changed task to ProcessingInstallScript with ""
pressure-vessel-wrap[2938]: W: Found more than one possible libdrm data directory from provider
/nix/store/6i1j2v9xn18wmiqqs5a7fyg9hkd94dx8-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_hash_table_get_keys_as_array
Failed to load module: /nix/store/6i1j2v9xn18wmiqqs5a7fyg9hkd94dx8-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
Proton: Upgrading prefix from 7.0-100 to 8.0-100 (/home/me/.local/share/Steam/steamapps/compatdata/1240440/)
fsync: up and running.
wine: RLIMIT_NICE is <= 20, unable to use setpriority safely

(wine:3190): GStreamer-WARNING **: 19:48:57.212: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstadder.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstadder.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.212: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstapp.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstapp.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.212: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstaudioconvert.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstaudioconvert.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.212: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstaudioparsers.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstaudioparsers.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.213: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstaudioresample.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstaudioresample.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.213: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstautodetect.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstautodetect.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.213: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstavi.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstavi.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.213: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstcoreelements.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstcoreelements.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.213: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstcoretracers.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstcoretracers.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.213: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstdebug.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstdebug.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.213: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstdeinterlace.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstdeinterlace.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.213: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstid3demux.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstid3demux.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.213: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstisomp4.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstisomp4.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.214: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstlibav.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstlibav.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.214: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstmatroska.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstmatroska.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.214: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstmpg123.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstmpg123.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.214: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstnavigationtest.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstnavigationtest.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.214: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstogg.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstogg.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.214: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstopengl.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstopengl.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.214: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstopus.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstopus.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.214: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstpbtypes.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstpbtypes.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.214: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstplayback.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstplayback.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.215: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstrsdav1d.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstrsdav1d.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.215: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstsoup.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstsoup.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.215: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgsttheora.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgsttheora.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.215: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgsttypefindfunctions.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgsttypefindfunctions.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.215: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstvideobox.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstvideobox.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.215: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstvideoconvert.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstvideoconvert.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.215: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstvideofilter.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstvideofilter.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.215: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstvideoscale.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstvideoscale.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.215: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstvorbis.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstvorbis.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.216: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstvpx.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstvpx.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.216: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstwavparse.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstwavparse.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.216: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstximagesink.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libgstximagesink.so: wrong ELF class: ELFCLASS64

(wine:3190): GStreamer-WARNING **: 19:48:57.217: Failed to load plugin '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libprotonmediaconverter.so': /home/me/.local/share/Steam/steamapps/common/Proton - Experimental/files/lib64/gstreamer-1.0/libprotonmediaconverter.so: wrong ELF class: ELFCLASS64
wine: configuration in L"/home/me/.local/share/Steam/steamapps/compatdata/1240440/pfx" has been updated.
GameAction [AppID 1240440, ActionID 1] : LaunchApp changed task to SynchronizingCloud with ""
GameAction [AppID 1240440, ActionID 1] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 1240440, ActionID 1] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 1240440, ActionID 1] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 1240440, ActionID 1] : LaunchApp continues with user response "CreatingProcess"
/bin/sh\0-c\0/home/me/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1240440 -- /home/me/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/me/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental'/proton waitforexitandrun  '/home/me/.local/share/Steam/steamapps/common/Halo Infinite/HaloInfinite.exe'\0
Game process added : AppID 1240440 "/home/me/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1240440 -- /home/me/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/me/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental'/proton waitforexitandrun  '/home/me/.local/share/Steam/steamapps/common/Halo Infinite/HaloInfinite.exe'", ProcID 3226, IP 0.0.0.0:0
chdir /home/me/.local/share/Steam/steamapps/common/Halo Infinite
ERROR: ld.so: object '/home/me/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 1240440, ActionID 1] : LaunchApp changed task to WaitingGameWindow with ""
ERROR: ld.so: object '/home/me/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/me/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/me/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/me/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 1240440, ActionID 1] : LaunchApp changed task to Completed with ""
pressure-vessel-wrap[3230]: W: Found more than one possible libdrm data directory from provider
/nix/store/6i1j2v9xn18wmiqqs5a7fyg9hkd94dx8-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_hash_table_get_keys_as_array
Failed to load module: /nix/store/6i1j2v9xn18wmiqqs5a7fyg9hkd94dx8-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
fsync: up and running.
wine: RLIMIT_NICE is <= 20, unable to use setpriority safely
ThreadGetProcessExitCode: no such process 3377
ThreadGetProcessExitCode: no such process 3375
ThreadGetProcessExitCode: no such process 3231
ThreadGetProcessExitCode: no such process 3380
Game process updated : AppID 1240440 "/home/me/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1240440 -- /home/me/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/me/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental'/proton waitforexitandrun  '/home/me/.local/share/Steam/steamapps/common/Halo Infinite/HaloInfinite.exe'", ProcID 3376, IP 0.0.0.0:0
Setting breakpad minidump AppID = 1240440
Steam_SetMinidumpSteamID:  Caching Steam ID:  76561198056731916 [API loaded no]
Game process updated : AppID 1240440 "/home/me/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1240440 -- /home/me/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/me/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental'/proton waitforexitandrun  '/home/me/.local/share/Steam/steamapps/common/Halo Infinite/HaloInfinite.exe'", ProcID 3455, IP 0.0.0.0:0
Setting breakpad minidump AppID = 1240440
SteamInternal_SetMinidumpSteamID:  Caching Steam ID:  76561198056731916 [API loaded no]
Fossilize INFO: Overriding serialization path: "/home/me/.local/share/Steam/steamapps/shadercache/1240440/fozpipelinesv6/steamapprun_pipeline_cache".
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
ThreadGetProcessExitCode: no such process 3471
ThreadGetProcessExitCode: no such process 3469
ThreadGetProcessExitCode: no such process 3431
ThreadGetProcessExitCode: no such process 3422
ThreadGetProcessExitCode: no such process 3415
ThreadGetProcessExitCode: no such process 3409
ThreadGetProcessExitCode: no such process 3385
ThreadGetProcessExitCode: no such process 3382
ThreadGetProcessExitCode: no such process 3376
ThreadGetProcessExitCode: no such process 3374
pid 3378 != 3377, skipping destruction (fork without exec?)
Game process removed: AppID 1240440 "/home/me/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1240440 -- /home/me/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/me/.local/share/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/me/.local/share/Steam/steamapps/common/Proton - Experimental'/proton waitforexitandrun  '/home/me/.local/share/Steam/steamapps/common/Halo Infinite/HaloInfinite.exe'", ProcID 3455 
ThreadGetProcessExitCode: no such process 3455
ThreadGetProcessExitCode: no such process 3395
ThreadGetProcessExitCode: no such process 3230
Game 1240440 created interface STEAMAPPS_INTERFACE_VERSION008 / 
Game 1240440 created interface STEAMHTMLSURFACE_INTERFACE_VERSION_005 / 
Game 1240440 created interface SteamUser020 / User
Game 1240440 created interface SteamUtils009 / 
Game 1240440 method call count for IClientAppManager::GetCurrentLanguage : 2
Game 1240440 method call count for IClientAppManager::GetLaunchCommandLine : 1
Game 1240440 method call count for IClientAppManager::BIsDlcEnabled : 1
Game 1240440 method call count for IClientAppManager::IsAppDlcInstalled : 1
Game 1240440 method call count for IClientUtils::RecordSteamInterfaceCreation : 5
Game 1240440 method call count for IClientUtils::GetAppID : 6
Game 1240440 method call count for IClientUser::BIsSubscribedApp : 3
Game 1240440 method call count for IClientUser::GetSteamID : 1
Uploaded AppInterfaceStats to Steam
```
**I believe the relevant line is:**
> vulkan: No DRI3 support detected - required for presentation

**System**
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.12-xanmod1, NixOS, 23.05 (Stoat), 23.05pre478022.d6b863fd9b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228586
