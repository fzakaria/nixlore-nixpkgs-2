From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Sat, 01 Jul 2023 01:08:45 +0000
Message-ID: <238101.c1615323547@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1615323547
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While steam launches perfectly for me, using Proton 8.0+ will lead to various issues like a set of dependencies refusing to install, (e.g. DirectX), and when launching the EA game launcher for NFS Heat, will lead to the same error of:
```
(process:57874): GLib-GObject-CRITICAL **: 02:41:10.794: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
```
Full CLI output of steam using Proton Experimental launching NFS Heat and getting into the EA launcher
```
 % steam
steam.sh[60830]: Running Steam on nixos 23.11 64-bit
steam.sh[60830]: STEAM_RUNTIME is enabled automatically
setup.sh[60908]: Steam runtime environment up-to-date!
run.sh[60920]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
steam.sh[60830]: Steam client's requirements are satisfied
[2023-07-01 03:03:42] Startup - updater built Jun 28 2023 23:05:30
[2023-07-01 03:03:42] Startup - Steam Client launched with: '/home/sofi/.local/share/Steam/ubuntu12_32/steam'
[2023-07-01 03:03:42] Opted in to client beta 'publicbeta' via beta file
You are in the 'publicbeta' client beta.
07/01 03:03:42 Init: Installing breakpad exception handler for appid(steam)/version(1688001191)/tid(60943)
[2023-07-01 03:03:42] Loading cached metrics from disk (/home/sofi/.local/share/Steam/package/steam_client_metrics.bin)
[2023-07-01 03:03:42] Using the following download hosts for Public, Realm steamglobal
[2023-07-01 03:03:42] 1. https://client-update.akamai.steamstatic.com, /, Realm 'steamglobal', weight was 1000, source = 'update_hosts_cached.vdf'
[2023-07-01 03:03:42] 2. https://cdn.cloudflare.steamstatic.com, /client/, Realm 'steamglobal', weight was 1, source = 'update_hosts_cached.vdf'
[2023-07-01 03:03:42] 3. http://media.steampowered.com, /client/, Realm 'steamglobal', weight was 1, source = 'baked in'
[2023-07-01 03:03:42] Verifying installation...
[2023-07-01 03:03:42] Verification complete
/nix/store/p7njqfc1l00hxvm5zvjshahxqca5k9vm-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/p7njqfc1l00hxvm5zvjshahxqca5k9vm-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/gdmf479v2jnb55y9nwckhr47q54qq10a-gvfs-1.50.4/lib/gio/modules/libgvfsdbus.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/gdmf479v2jnb55y9nwckhr47q54qq10a-gvfs-1.50.4/lib/gio/modules/libgvfsdbus.so
Loaded SDL version 3.0.0-1782-g214d5daa3
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf0a2c6b0
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf0a2af80
GetWin32Stats: display was not open yet, good
ComputeStartupMode: found registry default startup mode: 0
Switching to desktopui, since -vgui was not specified
GetWin32Stats: display was not open yet, good
steamwebhelper.sh[60949]: Runtime for steamwebhelper: defaulting to /home/sofi/.local/share/Steam/ubuntu12_64/steam-runtime-heavy
steamwebhelper.sh[60949]: glibc >= 2.34, partially disabling sandbox until CEF supports clone3()
CAppInfoCacheReadFromDiskThread took 160 milliseconds to initialize
Failed to init SteamVR because it isn't installed
local (potentially out of sync) copy of roaming config loaded - 57228 bytes.
BRefreshApplicationsInLibrary 1: 106ms
roaming config store loaded successfully - 57228 bytes.
migrating temporary roaming config store
System startup time: 3.50 seconds
BuildCompleteAppOverviewChange: 731 apps
RegisterForAppOverview 1: 49ms
RegisterForAppOverview 2: 49ms
ExecCommandLine: "'/home/sofi/.local/share/Steam/ubuntu12_32/steam'"
GameAction [AppID 1222680, ActionID 1] : LaunchApp changed task to ProcessingInstallScript with ""
pressure-vessel-wrap[62335]: W: Found more than one possible libdrm data directory from provider
/nix/store/28rngi2lbkcx4vzq331hlhf8bgq0351m-glib-networking-2.76.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/28rngi2lbkcx4vzq331hlhf8bgq0351m-glib-networking-2.76.0/lib/gio/modules/libgiolibproxy.so
/nix/store/28rngi2lbkcx4vzq331hlhf8bgq0351m-glib-networking-2.76.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_byte_array_steal
Failed to load module: /nix/store/28rngi2lbkcx4vzq331hlhf8bgq0351m-glib-networking-2.76.0/lib/gio/modules/libgiognutls.so
/nix/store/28rngi2lbkcx4vzq331hlhf8bgq0351m-glib-networking-2.76.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/28rngi2lbkcx4vzq331hlhf8bgq0351m-glib-networking-2.76.0/lib/gio/modules/libgiognomeproxy.so
/nix/store/p7njqfc1l00hxvm5zvjshahxqca5k9vm-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_hash_table_get_keys_as_array
Failed to load module: /nix/store/p7njqfc1l00hxvm5zvjshahxqca5k9vm-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/gdmf479v2jnb55y9nwckhr47q54qq10a-gvfs-1.50.4/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/gdmf479v2jnb55y9nwckhr47q54qq10a-gvfs-1.50.4/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/gdmf479v2jnb55y9nwckhr47q54qq10a-gvfs-1.50.4/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/gdmf479v2jnb55y9nwckhr47q54qq10a-gvfs-1.50.4/lib/gio/modules/libgvfsdbus.so
fsync: up and running.
wine: Using setpriority to control niceness in the [-10,10] range
GameAction [AppID 1222680, ActionID 1] : LaunchApp changed task to SynchronizingControllerConfig with ""
GameAction [AppID 1222680, ActionID 1] : LaunchApp changed task to ProcessingShaderCache with ""
GameAction [AppID 1222680, ActionID 1] : LaunchApp waiting for user response to ProcessingShaderCache ""
Fossilize INFO: Setting autogroup scheduling.
GameAction [AppID 1222680, ActionID 1] : LaunchApp continues with user response "skip"
GameAction [AppID 1222680, ActionID 1] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 1222680, ActionID 1] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 1222680, ActionID 1] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 1222680, ActionID 1] : LaunchApp continues with user response "CreatingProcess"
/bin/sh\0-c\0PROTON_ENABLE_NVAPI=1 DXVK_ASYNC=1 /home/sofi/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1222680 -- /home/sofi/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/mnt/games/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/sofi/.local/share/Steam/steamapps/common/Proton - Experimental'/proton waitforexitandrun  'link2ea://launchgame/1222680?platform=steam&theme=nfsh'\0
Game process added : AppID 1222680 "PROTON_ENABLE_NVAPI=1 DXVK_ASYNC=1 /home/sofi/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1222680 -- /home/sofi/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/mnt/games/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/sofi/.local/share/Steam/steamapps/common/Proton - Experimental'/proton waitforexitandrun  'link2ea://launchgame/1222680?platform=steam&theme=nfsh'", ProcID 62605, IP 0.0.0.0:0
chdir "/mnt/games/Steam/steamapps/common/Need for Speed Heat"
ERROR: ld.so: object '/home/sofi/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/sofi/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/sofi/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/sofi/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/sofi/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 1222680, ActionID 1] : LaunchApp changed task to WaitingGameWindow with ""
GameAction [AppID 1222680, ActionID 1] : LaunchApp changed task to Completed with ""
pressure-vessel-wrap[62606]: W: Found more than one possible libdrm data directory from provider
/nix/store/28rngi2lbkcx4vzq331hlhf8bgq0351m-glib-networking-2.76.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/28rngi2lbkcx4vzq331hlhf8bgq0351m-glib-networking-2.76.0/lib/gio/modules/libgiolibproxy.so
/nix/store/28rngi2lbkcx4vzq331hlhf8bgq0351m-glib-networking-2.76.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_byte_array_steal
Failed to load module: /nix/store/28rngi2lbkcx4vzq331hlhf8bgq0351m-glib-networking-2.76.0/lib/gio/modules/libgiognutls.so
/nix/store/28rngi2lbkcx4vzq331hlhf8bgq0351m-glib-networking-2.76.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/28rngi2lbkcx4vzq331hlhf8bgq0351m-glib-networking-2.76.0/lib/gio/modules/libgiognomeproxy.so
/nix/store/p7njqfc1l00hxvm5zvjshahxqca5k9vm-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_hash_table_get_keys_as_array
Failed to load module: /nix/store/p7njqfc1l00hxvm5zvjshahxqca5k9vm-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/gdmf479v2jnb55y9nwckhr47q54qq10a-gvfs-1.50.4/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/gdmf479v2jnb55y9nwckhr47q54qq10a-gvfs-1.50.4/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/gdmf479v2jnb55y9nwckhr47q54qq10a-gvfs-1.50.4/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/gdmf479v2jnb55y9nwckhr47q54qq10a-gvfs-1.50.4/lib/gio/modules/libgvfsdbus.so
fsync: up and running.
wine: Using setpriority to control niceness in the [-10,10] range
ThreadGetProcessExitCode: no such process 62803
ThreadGetProcessExitCode: no such process 62801
ThreadGetProcessExitCode: no such process 62607
ThreadGetProcessExitCode: no such process 62806
Game process updated : AppID 1222680 "PROTON_ENABLE_NVAPI=1 DXVK_ASYNC=1 /home/sofi/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1222680 -- /home/sofi/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/mnt/games/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/sofi/.local/share/Steam/steamapps/common/Proton - Experimental'/proton waitforexitandrun  'link2ea://launchgame/1222680?platform=steam&theme=nfsh'", ProcID 62802, IP 0.0.0.0:0
Setting breakpad minidump AppID = 1222680
Steam_SetMinidumpSteamID:  Caching Steam ID:  76561198041538495 [API loaded no]
ThreadGetProcessExitCode: no such process 62849
Game process added : AppID 1182480 "", ProcID 62872, IP 0.0.0.0:0
info:  Game: EABackgroundService.exe
info:  DXVK: v2.2-98-g089585890137269
info:  Vulkan: Found vkGetInstanceProcAddr in winevulkan.dll @ 0x2d4add830
info:  Built-in extension providers:
info:    Win32 WSI
info:    OpenVR
info:    OpenXR
warn:  OpenXR: Unable to get required Vulkan instance extensions size
info:  Enabled instance extensions:
info:    VK_EXT_surface_maintenance1
info:    VK_KHR_get_surface_capabilities2
info:    VK_KHR_surface
info:    VK_KHR_win32_surface
warn:  Skipping CPU adapter: llvmpipe (LLVM 15.0.7, 256 bits)
warn:  Skipping CPU adapter: llvmpipe (LLVM 15.0.7, 256 bits)
warn:  OpenXR: Unable to get required Vulkan Device extensions size
info:  NVIDIA GeForce RTX 2060:
info:    Driver : NVIDIA 535.54.3
info:    Memory Heap[0]: 
info:      Size: 6144 MiB
info:      Flags: 0x1
info:      Memory Type[1]: Property Flags = 0x1
info:    Memory Heap[1]: 
info:      Size: 17988 MiB
info:      Flags: 0x0
info:      Memory Type[0]: Property Flags = 0x0
info:      Memory Type[2]: Property Flags = 0x6
info:      Memory Type[3]: Property Flags = 0xe
info:    Memory Heap[2]: 
info:      Size: 246 MiB
info:      Flags: 0x1
info:      Memory Type[4]: Property Flags = 0x7
info:  NVIDIA GeForce RTX 2060:
info:    Driver : NVIDIA 535.54.3
info:    Memory Heap[0]: 
info:      Size: 6144 MiB
info:      Flags: 0x1
info:      Memory Type[1]: Property Flags = 0x1
info:    Memory Heap[1]: 
info:      Size: 17988 MiB
info:      Flags: 0x0
info:      Memory Type[0]: Property Flags = 0x0
info:      Memory Type[2]: Property Flags = 0x6
info:      Memory Type[3]: Property Flags = 0xe
info:    Memory Heap[2]: 
info:      Size: 246 MiB
info:      Flags: 0x1
info:      Memory Type[4]: Property Flags = 0x7
info:  DXGI: NvAPI workaround enabled, reporting AMD GPU
07/01 03:04:32 Init: Installing breakpad exception handler for appid(gameoverlayui)/version(20230628230553)/tid(63008)
07/01 03:04:32 Init: Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)/tid(63008)
ThreadGetProcessExitCode: no such process 63006
ThreadGetProcessExitCode: no such process 63256
Game process removed: AppID 1182480 "", ProcID 62872 
ThreadGetProcessExitCode: no such process 62872
Game 1182480 created interface SteamController008 / 
Game 1182480 created interface SteamInput006 / 
Game 1182480 created interface SteamUser021 / 
Game 1182480 created interface SteamUser021 / User
Game 1182480 created interface SteamUtils010 / 
Game 1182480 method call count for IClientUtils::SetGameLauncherMode : 2
Game 1182480 method call count for IClientUtils::RecordSteamInterfaceCreation : 7
Game 1182480 method call count for IClientUtils::GetAppID : 9
Game 1182480 method call count for IClientUser::GetAuthSessionTicket : 1
Game 1182480 method call count for IClientUser::GetSteamID : 1
Game 1182480 method call count for IClientUser::BLoggedOn : 1
Uploaded AppInterfaceStats to Steam
ThreadGetProcessExitCode: no such process 62997

(process:63008): GLib-GObject-CRITICAL **: 03:04:42.021: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
Fossilize INFO: Overriding serialization path: "/mnt/games/Steam/steamapps/shadercache/1222680/fozpipelinesv6/steamapprun_pipeline_cache".
Fossilize INFO: Overriding serialization path: "/mnt/games/Steam/steamapps/shadercache/1222680/fozpipelinesv6/steamapprun_pipeline_cache".
Fossilize INFO: Overriding serialization path: "/mnt/games/Steam/steamapps/shadercache/1222680/fozpipelinesv6/steamapprun_pipeline_cache".
Fossilize INFO: Overriding serialization path: "/mnt/games/Steam/steamapps/shadercache/1222680/fozpipelinesv6/steamapprun_pipeline_cache".
reaping pid: 63008 -- gameoverlayui
ThreadGetProcessExitCode: no such process 62949
ThreadGetProcessExitCode: no such process 62856
ThreadGetProcessExitCode: no such process 62836
ThreadGetProcessExitCode: no such process 62822
ThreadGetProcessExitCode: no such process 62811
ThreadGetProcessExitCode: no such process 62796
ThreadGetProcessExitCode: no such process 62606
pid 62804 != 62803, skipping destruction (fork without exec?)
Game process removed: AppID 1222680 "PROTON_ENABLE_NVAPI=1 DXVK_ASYNC=1 /home/sofi/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1222680 -- /home/sofi/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/mnt/games/Steam/steamapps/common/SteamLinuxRuntime_sniper'/_v2-entry-point --verb=waitforexitandrun -- '/home/sofi/.local/share/Steam/steamapps/common/Proton - Experimental'/proton waitforexitandrun  'link2ea://launchgame/1222680?platform=steam&theme=nfsh'", ProcID 62872 
ThreadGetProcessExitCode: no such process 62842
ThreadGetProcessExitCode: no such process 62808
ThreadGetProcessExitCode: no such process 62802
Uploaded AppInterfaceStats to Steam
ExecuteSteamURL: "steam://open/steam://exit/"
[2023-07-01 03:05:15] Shutdown
```
I cannot figure out if this is a NixOS issue or a Steam issue. As it seems very irregular and shows up differently for similar installs of Steam.
