From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: Cyberpunk 2077 not working
Date: Sun, 27 Feb 2022 01:37:44 +0000
Message-ID: <162036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162036
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Game doesn't launch, a modal pops up that asks me if I want to report the error.
There's an `Unhandled exception: page fault on read access to 0x0000000000000060 in 64-bit code` and there are various modules that failed to load. See the full log below.

  Log (partial)```
  GameAction [AppID 1091500, ActionID 1] : LaunchApp changed task to ProcessingInstallScript with ""
  /nix/store/y15sx5yvdflvzsp0f6i935ylfkr22453-glib-networking-2.70.1/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_new
  Failed to load module: /nix/store/y15sx5yvdflvzsp0f6i935ylfkr22453-glib-networking-2.70.1/lib/gio/modules/libgiognomeproxy.so
  /nix/store/y15sx5yvdflvzsp0f6i935ylfkr22453-glib-networking-2.70.1/lib/gio/modules/libgiognutls.so: undefined symbol: g_byte_array_steal
  Failed to load module: /nix/store/y15sx5yvdflvzsp0f6i935ylfkr22453-glib-networking-2.70.1/lib/gio/modules/libgiognutls.so
  /nix/store/y15sx5yvdflvzsp0f6i935ylfkr22453-glib-networking-2.70.1/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_set_task_data
  Failed to load module: /nix/store/y15sx5yvdflvzsp0f6i935ylfkr22453-glib-networking-2.70.1/lib/gio/modules/libgiolibproxy.so
  /nix/store/2anfhzjz6d4n5xx5k5bfc9png6bjxis6-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_type_ensure
  Failed to load module: /nix/store/2anfhzjz6d4n5xx5k5bfc9png6bjxis6-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
  /nix/store/51ml9zs3s94k2mnr54hyw0qy4qlcq5dq-gvfs-1.48.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_new
  Failed to load module: /nix/store/51ml9zs3s94k2mnr54hyw0qy4qlcq5dq-gvfs-1.48.1/lib/gio/modules/libgioremote-volume-monitor.so
  /nix/store/51ml9zs3s94k2mnr54hyw0qy4qlcq5dq-gvfs-1.48.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_new
  Failed to load module: /nix/store/51ml9zs3s94k2mnr54hyw0qy4qlcq5dq-gvfs-1.48.1/lib/gio/modules/libgvfsdbus.so
  pressure-vessel-wrap[373055]: W: Found more than one possible libdrm data directory from provider
  fsync: up and running.
  wine: RLIMIT_NICE is <= 20, unable to use setpriority safely
  WARNING: radv is not a conformant Vulkan implementation, testing use only.
  Installing breakpad exception handler for appid(steam)/version(1642451672)
  GameAction [AppID 1091500, ActionID 1] : LaunchApp changed task to SynchronizingCloud with ""
  GameAction [AppID 1091500, ActionID 1] : LaunchApp changed task to SynchronizingControllerConfig with ""
  Opted-in Controller Mask for AppId 1091500: 0
  GameAction [AppID 1091500, ActionID 1] : LaunchApp changed task to ProcessingShaderCache with ""
  Fossilize INFO: Setting autogroup scheduling.
  Fossilize INFO: Setting autogroup scheduling.
  GameAction [AppID 1091500, ActionID 1] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
  GameAction [AppID 1091500, ActionID 1] : LaunchApp changed task to CreatingProcess with ""
  GameAction [AppID 1091500, ActionID 1] : LaunchApp waiting for user response to CreatingProcess ""
  GameAction [AppID 1091500, ActionID 1] : LaunchApp continues with user response "CreatingProcess"
  /bin/sh\0-c\0/home/felschr/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1091500 -- '/home/felschr/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier'/_v2-entry-point --verb=waitforexitandrun -- '/home/felschr/.local/share/Steam/steamapps/common/Proton 7.0'/proton waitforexitandrun  '/home/felschr/.local/share/Steam/steamapps/common/Cyberpunk 2077/REDprelauncher.exe' --launcher-skip -skipStartScreen\0
  Game process added : AppID 1091500 "/home/felschr/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1091500 -- '/home/felschr/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier'/_v2-entry-point --verb=waitforexitandrun -- '/home/felschr/.local/share/Steam/steamapps/common/Proton 7.0'/proton waitforexitandrun  '/home/felschr/.local/share/Steam/steamapps/common/Cyberpunk 2077/REDprelauncher.exe' --launcher-skip -skipStartScreen", ProcID 373443, IP 0.0.0.0:0
  chdir /home/felschr/.local/share/Steam/steamapps/common/Cyberpunk 2077
  ERROR: ld.so: object '/home/felschr/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
  ERROR: ld.so: object '/home/felschr/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
  ERROR: ld.so: object '/home/felschr/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
  GameAction [AppID 1091500, ActionID 1] : LaunchApp changed task to WaitingGameWindow with ""
  ERROR: ld.so: object '/home/felschr/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
  ERROR: ld.so: object '/home/felschr/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
  GameAction [AppID 1091500, ActionID 1] : LaunchApp changed task to Completed with ""
  pid 373447 != 373444, skipping destruction (fork without exec?)
  /nix/store/y15sx5yvdflvzsp0f6i935ylfkr22453-glib-networking-2.70.1/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_new
  Failed to load module: /nix/store/y15sx5yvdflvzsp0f6i935ylfkr22453-glib-networking-2.70.1/lib/gio/modules/libgiognomeproxy.so
  /nix/store/y15sx5yvdflvzsp0f6i935ylfkr22453-glib-networking-2.70.1/lib/gio/modules/libgiognutls.so: undefined symbol: g_byte_array_steal
  Failed to load module: /nix/store/y15sx5yvdflvzsp0f6i935ylfkr22453-glib-networking-2.70.1/lib/gio/modules/libgiognutls.so
  /nix/store/y15sx5yvdflvzsp0f6i935ylfkr22453-glib-networking-2.70.1/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_set_task_data
  Failed to load module: /nix/store/y15sx5yvdflvzsp0f6i935ylfkr22453-glib-networking-2.70.1/lib/gio/modules/libgiolibproxy.so
  /nix/store/2anfhzjz6d4n5xx5k5bfc9png6bjxis6-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_type_ensure
  Failed to load module: /nix/store/2anfhzjz6d4n5xx5k5bfc9png6bjxis6-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
  /nix/store/51ml9zs3s94k2mnr54hyw0qy4qlcq5dq-gvfs-1.48.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_new
  Failed to load module: /nix/store/51ml9zs3s94k2mnr54hyw0qy4qlcq5dq-gvfs-1.48.1/lib/gio/modules/libgioremote-volume-monitor.so
  /nix/store/51ml9zs3s94k2mnr54hyw0qy4qlcq5dq-gvfs-1.48.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_new
  Failed to load module: /nix/store/51ml9zs3s94k2mnr54hyw0qy4qlcq5dq-gvfs-1.48.1/lib/gio/modules/libgvfsdbus.so
  pressure-vessel-wrap[373444]: W: Found more than one possible libdrm data directory from provider
  fsync: up and running.
  wine: RLIMIT_NICE is <= 20, unable to use setpriority safely
  Game process updated : AppID 1091500 "/home/felschr/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1091500 -- '/home/felschr/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier'/_v2-entry-point --verb=waitforexitandrun -- '/home/felschr/.local/share/Steam/steamapps/common/Proton 7.0'/proton waitforexitandrun  '/home/felschr/.local/share/Steam/steamapps/common/Cyberpunk 2077/REDprelauncher.exe' --launcher-skip -skipStartScreen", ProcID 373592, IP 0.0.0.0:0
  Setting breakpad minidump AppID = 1091500
  Steam_SetMinidumpSteamID:  Caching Steam ID:  76561198037408659 [API loaded no]
  WARNING: radv is not a conformant Vulkan implementation, testing use only.
  WARNING: radv is not a conformant Vulkan implementation, testing use only.
  2022-02-27 02:03:00.768 [Information][ (0)] [TID 316][red-prelauncher]: Log started. Application version: 2.4.1.108 (2022-02-03 14:44).
  2022-02-27 02:03:00.776 [Information][ (0)] [TID 316][red-prelauncher]: Operating system: Windows 8 6.2 (Build 9200) (IA32)
  2022-02-27 02:03:00.783 [Information][ (0)] [TID 316][red-prelauncher]: Platform identification: win10 64-bit, WINE 7.0
  2022-02-27 02:03:00.791 [Information][ (0)] [TID 316][red-prelauncher]: Current working directory: 'S:/common/Cyberpunk 2077', filesystem: '
  NTFS'.
  2022-02-27 02:03:00.799 [Information][ (0)] [TID 316][red-prelauncher]: Reading the launcher game configuration file 'S:/common/Cyberpunk 20
  77\launcher-configuration.json'.
  2022-02-27 02:03:00.809 [Information][ (0)] [TID 316][red-prelauncher]: Reading the launcher language configuration file 'S:/common/Cyberpun
  k 2077\launcher-language.json'.
  2022-02-27 02:03:00.819 [Information][ (0)] [TID 316][red-prelauncher]: The launcher language configuration file doesn't exist.
  2022-02-27 02:03:00.826 [Error][ (0)] [TID 316][red-prelauncher]: The launcher language configuration file did not have any contents.
  2022-02-27 02:03:00.834 [Information][ (0)] [TID 316][red-prelauncher]: Skipping REDlauncher due to commandline options.
  2022-02-27 02:03:00.840 [Information][ (0)] [TID 316][red-prelauncher]: Requested to launch the game.
  2022-02-27 02:03:00.884 [Information][ (0)] [TID 316][red-prelauncher]: The game was launched under PID 328.
  2022-02-27 02:03:00.899 [Information][ (0)] [TID 316][red-prelauncher]: The 'Application' SSL manager is initialized.
  2022-02-27 02:03:00.908 [Information][ (0)] [TID 316][red-prelauncher]: Threads created for HttpClient: download=1, regular=1, high=1
  WARNING: radv is not a conformant Vulkan implementation, testing use only.
  2022-02-27 02:03:01.268 [Information][ (0)] [TID 316][red-prelauncher]: Destroying AuthenticatedHttpClient.
  2022-02-27 02:03:01.274 [Information][ (0)] [TID 316][red-prelauncher]: Shutting down SSL manager.
  Game process updated : AppID 1091500 "/home/felschr/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1091500 -- '/home/felschr/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier'/_v2-entry-point --verb=waitforexitandrun -- '/home/felschr/.local/share/Steam/steamapps/common/Proton 7.0'/proton waitforexitandrun  '/home/felschr/.local/share/Steam/steamapps/common/Cyberpunk 2077/REDprelauncher.exe' --launcher-skip -skipStartScreen", ProcID 373686, IP 0.0.0.0:0
  Setting breakpad minidump AppID = 1091500
  SteamInternal_SetMinidumpSteamID:  Caching Steam ID:  76561198037408659 [API loaded no]
  WARNING: radv is not a conformant Vulkan implementation, testing use only.
  WARNING: radv is not a conformant Vulkan implementation, testing use only.
  Fossilize INFO: Overriding serialization path: "/home/felschr/.local/share/Steam/steamapps/shadercache/1091500/fozpipelinesv6/steamapprun_pipeline_cache".
  WARNING: radv is not a conformant Vulkan implementation, testing use only.
  WARNING: radv is not a conformant Vulkan implementation, testing use only.
  wine: Unhandled page fault on read access to 0000000000000060 at address 000000017005E405 (thread 014c), starting debugger...
  Unhandled exception: page fault on read access to 0x0000000000000060 in 64-bit code (0x000000017005e405).
  Register dump:
   rip:000000017005e405 rsp:000000000021f050 rbp:0000000000ae0007 eflags:00010206 (  R- --  I   - -P- )
   rax:0000000000000001 rbx:00000003de4d02c0 rcx:0000000000000040 rdx:0000000000000000
   rsi:0000000000000000 rdi:0000000000000000  r8:0000000000000000  r9:0000000000000000 r10:00000000e611314a
   r11:00000001430ca662 r12:0000000000000000 r13:000000000021fdd0 r14:000000000021f198 r15:0000000000000000
  Stack dump:
  0x000000000021f050:  00000001402d9e01 0000000142e65ca0
  0x000000000021f060:  000000000021f030 0000000000000000
  0x000000000021f070:  00000003de4d02c0 0000000142ecb92e
  0x000000000021f080:  0000000000000000 00000003e2ce5900
  0x000000000021f090:  639f6a9400000000 00000003e22be900
  0x000000000021f0a0:  0000000000000000 0000000142e64b0c
  0x000000000021f0b0:  000000000021f030 00000003de4d02c0
  0x000000000021f0c0:  00000000e611314a 0000000000000000
  0x000000000021f0d0:  0000000000000000 00000003e2ce5900
  0x000000000021f0e0:  000000000021f840 0000000142c4a54b
  0x000000000021f0f0:  0000000000000400 000000000021f1f0
  0x000000000021f100:  00000001439fbbc0 0000000000000002
  Backtrace:
  =>0 0x000000017005e405 A_SHAFinal+0x3c305() in ntdll (0x0000000000ae0007)
    1 0x0000000142ecb92e ??1CAkRegisteredObj@@UEAA@XZ+0x17c5e() in cyberpunk2077 (0x0000000000ae0007)
    2 0x0000000142e64b0c EntryPoint+0x45f6f8() in cyberpunk2077 (0x0000000000ae0007)
    3 0x0000000142c4a54b EntryPoint+0x245137() in cyberpunk2077 (0x000000000021f1f0)
    4 0x0000000140723851 ?Bytes@WriteBytesCount@AK@@UEBAPEAEXZ+0x58e8d1() in cyberpunk2077 (0x000000000021f459)
    5 0x0000000140a6ec61 ?Bytes@WriteBytesCount@AK@@UEBAPEAEXZ+0x8d9ce1() in cyberpunk2077 (0x000000000021f600)
    6 0x000000014298fbe4 ?Bytes@WriteBytesCount@AK@@UEBAPEAEXZ+0x27fac64() in cyberpunk2077 (0x000000000021f600)
    7 0x0000000140a6c2da ?Bytes@WriteBytesCount@AK@@UEBAPEAEXZ+0x8d735a() in cyberpunk2077 (0x000000000021f730)
    8 0x0000000140a689e3 ?Bytes@WriteBytesCount@AK@@UEBAPEAEXZ+0x8d3a63() in cyberpunk2077 (0x000000000021f910)
    9 0x0000000140a674c2 ?Bytes@WriteBytesCount@AK@@UEBAPEAEXZ+0x8d2542() in cyberpunk2077 (0x0000000000000000)
    10 0x0000000140191ca0 in cyberpunk2077 (+0x191ca0) (0x0000000000000000)
    11 0x0000000140191d01 in cyberpunk2077 (+0x191d01) (0x0000000000000000)
    12 0x0000000142a053a6 ?Bytes@WriteBytesCount@AK@@UEBAPEAEXZ+0x2870426() in cyberpunk2077 (0x0000000000000000)
    13 0x000000007b62c999 ActivateActCtx+0x20d79() in kernel32 (0x0000000000000000)
    14 0x000000017005f1e3 A_SHAFinal+0x3d0e3() in ntdll (0x0000000000000000)
  0x000000017005e405 ntdll+0x5e405: cmpq  $0,0x0000000000000020(%rcx)
  Modules:
  Module  Address                                 Debug info      Name (93 modules)
  PE      0000000000790000-00000000007a9000       Deferred        vcruntime140
  PE      00000000007b0000-0000000000a38000       Deferred        icuin
  PE      0000000000a40000-0000000000c14000       Deferred        icuuc
  PE      0000000000c20000-0000000000c23000       Deferred        icudt
  PE      0000000000c30000-0000000000cc2000       Deferred        msvcp140
  PE      0000000000cd0000-00000000019be000       Deferred        galaxy64
  PE      00000000019c0000-0000000001a3d000       Deferred        bink2w64
  PE      0000000001a40000-0000000001c39000       Deferred        physx3common_x64
  PE      0000000001c40000-0000000001ccf000       Deferred        physx3characterkinematic_x64
  PE      0000000001cd0000-0000000001d5c000       Deferred        pxfoundation_x64
  PE      0000000001d60000-0000000001e05000       Deferred        physx3cooking_x64
  PE      0000000001e10000-0000000002091000       Deferred        physx3_x64
  PE      00000000020a0000-00000000020bb000       Deferred        redlexer_native
  PE      00000000020d0000-00000000020fd000       Deferred        amd_ags_x64
  PE      0000000002100000-0000000002233000       Deferred        oo2ext_7_win64
  PE      0000000079080000-0000000079089000       Deferred        gameservicessteam
  PE      000000007ab80000-000000007ad5d000       Deferred        gameoverlayrenderer64
  PE      000000007ad60000-000000007aea5000       Deferred        gfsdk_aftermath_lib.x64
  PE      000000007b000000-000000007b0d9000       Deferred        kernelbase
  PE      000000007b600000-000000007b812000       Export          kernel32
  PE      0000000138000000-00000001394e6000       Deferred        steamclient64
  PE      000000013b400000-000000013b444000       Deferred        steam_api64
  PE      0000000140000000-000000014522a000       Export          cyberpunk2077
  PE      0000000170000000-00000001700a1000       Export          ntdll
  PE      0000000180000000-000000018006b000       Deferred        libcurl
  PE      00000001c4ee0000-00000001c4f10000       Deferred        winspool
  PE      00000001c69e0000-00000001c72fb000       Deferred        shell32
  PE      00000001c8b40000-00000001c8b60000       Deferred        msacm32
  PE      00000001c8db0000-00000001c8e46000       Deferred        msvcrt
  PE      00000001cd860000-00000001cd868000       Deferred        api-ms-win-crt-utility-l1-1-0
  PE      00000001d97a0000-00000001d97a7000       Deferred        api-ms-win-core-fibers-l1-1-1
  PE      00000001dd3f0000-00000001dd4bd000       Deferred        crypt32
  PE      00000001e7610000-00000001e7617000       Deferred        normaliz
  PE      00000001ec2b0000-00000001ec2d5000       Deferred        ws2_32
  PE      00000001f51e0000-00000001f51f0000       Deferred        hid
  PE      0000000201cf0000-0000000201d0f000       Deferred        secur32
  PE      0000000205950000-0000000205958000       Deferred        api-ms-win-appmodel-runtime-l1-1-2
  PE      0000000215450000-0000000215457000       Deferred        api-ms-win-security-systemfunctions-l1-1-0
  PE      000000021a380000-000000021a392000       Deferred        xinput9_1_0
  PE      000000021a7e0000-000000021a855000       Deferred        setupapi
  PE      0000000226310000-0000000226317000       Deferred        api-ms-win-core-string-l1-1-0
  PE      0000000231ae0000-0000000231b62000       Deferred        rpcrt4
  PE      0000000236370000-000000023639d000       Deferred        winepulse
  PE      000000023d820000-000000023da6d000       Deferred        user32
  PE      0000000240030000-000000024005d000       Deferred        iphlpapi
  PE      0000000241850000-0000000241857000       Deferred        api-ms-win-crt-environment-l1-1-0
  PE      00000002419a0000-00000002419e0000       Deferred        wbemprox
  PE      000000024f470000-000000024f48f000       Deferred        mpr
  PE      0000000262250000-0000000262259000       Deferred        api-ms-win-crt-runtime-l1-1-0
  PE      000000026b4c0000-000000026b53a000       Deferred        gdi32
  PE      00000002739c0000-0000000273af7000       Deferred        oleaut32
  PE      0000000274a50000-0000000274a5d000       Deferred        kerberos
  PE      000000028ba60000-000000028ba67000       Deferred        api-ms-win-crt-time-l1-1-0
  PE      000000028dfa0000-000000028dfac000       Deferred        nsi
  PE      000000029cfc0000-000000029cfd6000       Deferred        dnsapi
  PE      000000029ea80000-000000029ea87000       Deferred        api-ms-win-core-datetime-l1-1-1
  PE      00000002bcfe0000-00000002bcfed000       Deferred        mswsock
  PE      00000002d4d40000-00000002d4d57000       Deferred        bcrypt
  PE      00000002e3540000-00000002e3591000       Deferred        shlwapi
  PE      00000002e8f10000-00000002e902a000       Deferred        ole32
  PE      00000002edf00000-00000002ee0ec000       Deferred        dxgi
  PE      00000002f1fa0000-00000002f1fae000       Deferred        version
  PE      00000002f7f20000-00000002f7f2c000       Deferred        vcruntime140_1
  PE      00000002fa030000-00000002fa037000       Deferred        api-ms-win-core-localization-obsolete-l1-2-0
  PE      000000030a2c0000-000000030a2c9000       Deferred        api-ms-win-crt-stdio-l1-1-0
  PE      000000030c980000-000000030c988000       Deferred        api-ms-win-core-synch-l1-2-0
  PE      00000003126f0000-0000000312709000       Deferred        shcore
  PE      0000000327020000-0000000327073000       Deferred        combase
  PE      000000032a700000-000000032a72a000       Deferred        sechost
  PE      0000000330260000-00000003302a0000       Deferred        advapi32
  PE      0000000336850000-000000033687b000       Deferred        mmdevapi
  PE      000000033b9e0000-000000033b9ed000       Deferred        powrprof
  PE      000000033ea00000-000000033ea09000       Deferred        api-ms-win-crt-string-l1-1-0
  PE      0000000344840000-0000000344848000       Deferred        api-ms-win-crt-filesystem-l1-1-0
  PE      0000000350a30000-0000000350a39000       Deferred        api-ms-win-crt-convert-l1-1-0
  PE      0000000351680000-0000000351688000       Deferred        api-ms-win-core-localization-l1-2-1
  PE      0000000355100000-0000000355107000       Deferred        api-ms-win-crt-locale-l1-1-0
  PE      0000000359050000-0000000359328000       Deferred        d3d11
  PE      000000035e4e0000-000000035e738000       Deferred        d3d12
  PE      0000000360a80000-0000000360a8a000       Deferred        api-ms-win-crt-math-l1-1-0
  PE      0000000375610000-0000000375648000       Deferred        win32u
  PE      00000003785e0000-00000003785ec000       Deferred        vulkan-1
  PE      000000038b5a0000-000000038b5f2000       Deferred        wldap32
  PE      000000039b510000-000000039b518000       Deferred        api-ms-win-crt-heap-l1-1-0
  PE      00000003a0440000-00000003a04c3000       Deferred        wininet
  PE      00000003af670000-00000003af72f000       Deferred        ucrtbase
  PE      00000003afd00000-00000003afd1a000       Deferred        imm32
  PE      00000003b6dc0000-00000003b6de2000       Deferred        winevulkan
  PE      00000003b8f00000-00000003b8fc1000       Deferred        winmm
  PE      00000003be590000-00000003be773000       Deferred        dbghelp
  PE      00007f1578910000-00007f1578913000       Deferred        lsteamclient
  PE      00007f1578d00000-00007f1578d03000       Deferred        wineopenxr
  PE      00007f1579700000-00007f1579704000       Deferred        winex11
  Threads:
  process  tid      prio (all id:s are in hex)
  00000020 steam.exe
          00000024    0
          000000cc    0
          00000144    0
  00000030 services.exe
          00000034    0
          00000038    0
          00000044    0
          00000064    0
          00000090    0
          000000a8    0
          000000fc    0
  0000003c winedevice.exe
          00000040    0
          0000004c    0
          00000050    0
          00000054    0
          00000058    0
          000000b4    0
  0000005c winedevice.exe
          00000060    0
          00000068    0
          0000006c    0
          00000070    0
          00000074    0
          00000078    0
          0000007c    0
          00000084    0
          000000c8    0
          000000e4    0
  00000088 plugplay.exe
          0000008c    0
          00000094    0
          00000098    0
          0000009c    0
          000000c0    0
          000000c4    0
          0000022c    0
  000000a0 svchost.exe
          000000a4    0
          000000ac    0
          000000b0    0
  000000b8 conhost.exe
          000000bc    0
  000000d0 explorer.exe
          000000d4    0
          000000e8    0
          000000ec    0
  000000f4 rpcss.exe
          000000f8    0
          00000104    0
          00000108    0
          0000010c    0
          00000110    0
          00000114    0
  0000011c tabtip.exe
          00000120    0
          00000134    0
          00000140    0
  00000148 (D) S:\common\Cyberpunk 2077\bin\x64\Cyberpunk2077.exe
          0000014c    0 <==
          00000174    0
          00000180    0
          00000184    0
          00000188    0
          0000018c    0
          00000190    0
          00000194    0
          00000198    0
          0000019c    0
          000001a0    0
          000001a4    0
          000001a8    0
          000001ac    0
          000001b0    0
          000001b4    0
          000001b8    0
          000001bc    0
          000001c4    0
          000001c8    0
          000001cc    0
          000001d0    0
          000001d4    0
          000001d8    0
          000001dc    0
          000001e0    0
          000001e4    0
          000001ec    1
          000001f0    0
          000001f4    1
          000001f8    0
          000001fc    0
          00000200    0
          00000204    0
          00000208    0
          0000020c    0
          00000210    0
          00000214    1
          00000218    1
          0000021c    0
          00000220    0
          00000224    1
          00000228    1
          00000248    0
  0000016c REDEngineErrorReporter.exe
          00000170    0
  00000178 conhost.exe
          0000017c    0
  00000230 CrashReporter.exe
          00000234    0
          00000240    0
          00000244    0
  System information:
      Wine build: wine-7.0
      Platform: x86_64
      Version: Windows 10
      Host system: Linux
      Host version: 5.16.10
  Installing breakpad exception handler for appid(steam)/version(1642451672)
  WARNING: radv is not a conformant Vulkan implementation, testing use only.
  WARNING: radv is not a conformant Vulkan implementation, testing use only.
  Fossilize INFO: Overriding serialization path: "/home/felschr/.local/share/Steam/steamapps/shadercache/1091500/fozpipelinesv6/steamapprun_pipeline_cache".
  Installing breakpad exception handler for appid(steam)/version(1642451672)
  Installing breakpad exception handler for appid(steam)/version(1642451672)
  pid 373594 != 373593, skipping destruction (fork without exec?)
  Game process removed: AppID 1091500 "/home/felschr/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1091500 -- '/home/felschr/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier'/_v2-entry-point --verb=waitforexitandrun -- '/home/felschr/.local/share/Steam/steamapps/common/Proton 7.0'/proton waitforexitandrun  '/home/felschr/.local/share/Steam/steamapps/common/Cyberpunk 2077/REDprelauncher.exe' --launcher-skip -skipStartScreen", ProcID 373686 
  Game 1091500 created interface STEAMUSERSTATS_INTERFACE_VERSION012 / 
  Game 1091500 created interface SteamUser021 / 
  Game 1091500 created interface SteamUser021 / User
  Game 1091500 created interface SteamUtils010 / 
  Game 1091500 method call count for IClientUserStats::RequestCurrentStats : 1
  Game 1091500 method call count for IClientUtils::RecordSteamInterfaceCreation : 4
  Game 1091500 method call count for IClientUtils::GetAppID : 5
  Game 1091500 method call count for IClientUser::GetSteamID : 1
  Game 1091500 method call count for IClientUser::BLoggedOn : 2
  Uploaded AppInterfaceStats to Steam
  ```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Cyberpunk 2077 via Steam with launch options `--launcher-skip -skipStartScreen`

### Expected behavior
Game should start.

### Additional information
Running on a system with an AMD RDNA2 GPU.
I also tried running with the changes from #157907 ([b69cf210b67552a921c89c57a273ba1e185ff062](https://github.com/jonringer/nixpkgs/commit/b69cf210b67552a921c89c57a273ba1e185ff062)) via:
`NIXPKGS_ALLOW_UNFREE=1 nix run --impure "github:jonringer/nixpkgs/steam-fixes#steam"`
Still failing, though.

### Notify maintainers
@jonringer

### Metadata
```console
 os: `Linux 5.16.10, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - nixpkgs: `/nix/store/65cmw2ws80b61dyysmnqn8py9vgqdydn-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162036
