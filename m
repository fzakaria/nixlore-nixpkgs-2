From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: fix paradox launchers, and electron apps
Date: Wed, 09 Dec 2020 03:18:39 +0000
Message-ID: <106409.c741499793@nixpkgs.nixlore.dev>
In-Reply-To: <106409@nixpkgs.nixlore.dev>
References: <106409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106409#issuecomment-741499793
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been playing Stellaris in a while, but that indeed does fix the launcher. However *Among Us* (using Proton 4.11) isn't happy:

```
Failed to initialize graphics.
Make sure you have DirectX 11 installed, have up to date
drivers for your graphics card and have not disabled
3D acceleration in display settings.
InitializeEngineGraphics failed
```

```
GameAction [AppID 945360, ActionID 1] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 945360, ActionID 1] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 945360, ActionID 1] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 945360, ActionID 1] : LaunchApp continues with user response "CreatingProcess"
Opted-in Controller Mask for AppId 945360: 0
Game update: AppID 945360 "", ProcID 575, IP 0.0.0.0:0
Starting app 945360
>>> Adding process 575 for game ID 945360
GameAction [AppID 945360, ActionID 1] : LaunchApp changed task to WaitingGameWindow with ""
GameAction [AppID 945360, ActionID 1] : LaunchApp changed task to Completed with ""
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
>>> Adding process 576 for game ID 945360
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
>>> Adding process 577 for game ID 945360
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
>>> Adding process 582 for game ID 945360
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
esync: up and running.
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
>>> Adding process 584 for game ID 945360
>>> Adding process 587 for game ID 945360
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
>>> Adding process 589 for game ID 945360
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
>>> Adding process 592 for game ID 945360
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
>>> Adding process 599 for game ID 945360
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
>>> Adding process 615 for game ID 945360
Game update: AppID 945360 "", ProcID 582, IP 0.0.0.0:0
RecordSteamInterfaceCreation (PID 582): SteamUtils009 / Utils
Setting breakpad minidump AppID = 945360
RecordSteamInterfaceCreation (PID 582): SteamUser019 / User
Steam_SetMinidumpSteamID:  Caching Steam ID:  76561197960527101 [API loaded no]
RecordSteamInterfaceCreation (PID 582): SteamUser019 / User
RecordSteamInterfaceCreation (PID 582): SteamFriends015 / Friends
RecordSteamInterfaceCreation (PID 582): SteamUtils009 / Utils
RecordSteamInterfaceCreation (PID 582): SteamMatchMaking009 / Matchmaking
RecordSteamInterfaceCreation (PID 582): SteamMatchMakingServers002 / MatchmakingServers
RecordSteamInterfaceCreation (PID 582): STEAMUSERSTATS_INTERFACE_VERSION011 / UserStats
RecordSteamInterfaceCreation (PID 582): STEAMAPPS_INTERFACE_VERSION008 / Apps
RecordSteamInterfaceCreation (PID 582): SteamNetworking005 / Networking
RecordSteamInterfaceCreation (PID 582): STEAMREMOTESTORAGE_INTERFACE_VERSION014 / RemoteStorage
RecordSteamInterfaceCreation (PID 582): STEAMSCREENSHOTS_INTERFACE_VERSION003 / Screenshots
RecordSteamInterfaceCreation (PID 582): STEAMHTTP_INTERFACE_VERSION002 / HTTP
RecordSteamInterfaceCreation (PID 582): SteamController006 / Controller
RecordSteamInterfaceCreation (PID 582): STEAMUGC_INTERFACE_VERSION010 / UGC
RecordSteamInterfaceCreation (PID 582): STEAMAPPLIST_INTERFACE_VERSION001 / AppList
RecordSteamInterfaceCreation (PID 582): STEAMMUSIC_INTERFACE_VERSION001 / Music
RecordSteamInterfaceCreation (PID 582): STEAMMUSICREMOTE_INTERFACE_VERSION001 / MusicRemote
RecordSteamInterfaceCreation (PID 582): STEAMHTMLSURFACE_INTERFACE_VERSION_004 / HTMLSurface
RecordSteamInterfaceCreation (PID 582): STEAMINVENTORY_INTERFACE_V002 / Inventory
RecordSteamInterfaceCreation (PID 582): STEAMVIDEO_INTERFACE_V002 / Video
RecordSteamInterfaceCreation (PID 582): STEAMPARENTALSETTINGS_INTERFACE_VERSION001 / ParentalSettings
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
>>> Adding process 631 for game ID 945360
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
>>> Adding process 635 for game ID 945360
Installing breakpad exception handler for appid(steam)/version(1607372145)
Installing breakpad exception handler for appid(steam)/version(1607372145)
Installing breakpad exception handler for appid(steam)/version(1607372145)
```
