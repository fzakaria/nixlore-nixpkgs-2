From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: gameoverlayui crash after one screenshot is taken
Date: Wed, 01 Feb 2023 14:42:00 +0000
Message-ID: <213992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213992
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When i start a game, the hint is displayed that i can start the Steam Overlay. It works to start it and go back to game.

But when i press the key to take a screenshot in Steam (tried `0`, `F11` and `-`), i don't get the visual or audio notification that a screenshot is taken and after that, i can't open the Overlay again and also don't take more screenshots.

It worked some time ago. I think before the last update.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start a game in Steam
2. Open Steam Overlay
3. Take a screenshot using Steam Hotkey
4. Try to open Overlay again (it should fail)

### Expected behavior
Being able to take screenshots and open the Overlay (not that important for me).

### Additional context

Tested games:

- Blush Blush (via Proton)
- GemCraft - Chasing Shadows (via Proton)
- Half-Life 2 (via Proton)
- Kingdom: New Lands (native)

so i suppose all games are affected

Terminal output:

```
GameAction [AppID 777130, ActionID 11] : LaunchApp changed task to ProcessingInstallScript with ""
GameAction [AppID 777130, ActionID 11] : LaunchApp changed task to SynchronizingCloud with ""
GameAction [AppID 777130, ActionID 11] : LaunchApp changed task to SynchronizingControllerConfig with ""
GameAction [AppID 777130, ActionID 11] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 777130, ActionID 11] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 777130, ActionID 11] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 777130, ActionID 11] : LaunchApp continues with user response "CreatingProcess"
/bin/sh\0-c\0/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=777130 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/run/media/davidak/476c15a0-7277-4427-b7e5-74ac022724bc/SteamLibrary/steamapps/common/BlushBlush/BlushBlush.x86_64'\0
Game process added : AppID 777130 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=777130 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/run/media/davidak/476c15a0-7277-4427-b7e5-74ac022724bc/SteamLibrary/steamapps/common/BlushBlush/BlushBlush.x86_64'", ProcID 827709, IP 0.0.0.0:0
chdir /run/media/davidak/476c15a0-7277-4427-b7e5-74ac022724bc/SteamLibrary/steamapps/common/BlushBlush
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 777130, ActionID 11] : LaunchApp changed task to WaitingGameWindow with ""
GameAction [AppID 777130, ActionID 11] : LaunchApp changed task to Completed with ""
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Installing breakpad exception handler for appid(gameoverlayui)/version(20221215212704)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
Game process updated : AppID 777130 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=777130 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/run/media/davidak/476c15a0-7277-4427-b7e5-74ac022724bc/SteamLibrary/steamapps/common/BlushBlush/BlushBlush.x86_64'", ProcID 827710, IP 0.0.0.0:0
Installing breakpad exception handler for appid(steam)/version(1674790765)
crash_20230201152507_5.dmp[827886]: Uploading dump (out-of-process)
/tmp/dumps/crash_20230201152507_5.dmp
Installing breakpad exception handler for appid(gameoverlayui)/version(20221215212704)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
Installing breakpad exception handler for appid(gameoverlayui)/version(20221215212704)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
Installing breakpad exception handler for appid(gameoverlayui)/version(20221215212704)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
Installing breakpad exception handler for appid(gameoverlayui)/version(20221215212704)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
Installing breakpad exception handler for appid(gameoverlayui)/version(20221215212704)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
crash_20230201152507_5.dmp[827886]: Finished uploading minidump (out-of-process): success = yes
crash_20230201152507_5.dmp[827886]: response: Discarded=1
crash_20230201152507_5.dmp[827886]: file ''/tmp/dumps/crash_20230201152507_5.dmp'', upload yes: ''Discarded=1''

src/steamexe/main.cpp (254) : Assertion Failed: reaping pid: 827767 -- gameoverlayui

src/steamexe/main.cpp (254) : Assertion Failed: reaping pid: 827767 -- gameoverlayui

src/steamexe/main.cpp (254) : Assertion Failed: reaping pid: 827900 -- gameoverlayui
```

### Notify maintainers
@jagajaga @jonringer 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7, NixOS, 22.11 (Raccoon), 22.11.1777.cdead16a444`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

![Screenshot from 2023-02-01 15-38-15](https://user-images.githubusercontent.com/91113/216072883-d7627e99-db22-417c-9ff3-73de5ad6e8e7.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213992
