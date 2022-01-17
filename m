From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: error loading libfuse.so.2
Date: Mon, 17 Jan 2022 00:28:54 +0000
Message-ID: <155278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155278
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[SuperTux](https://store.steampowered.com/app/1572920/SuperTux/) is now available on Steam. It is packaged with AppImage, which needs FUSE to run.

```
Opted-in Controller Mask for AppId 1572920: 1
Could not connect to X session manager: None of the authentication protocols specified are supported
Could not connect to X session manager: None of the authentication protocols specified are supported
Could not connect to X session manager: None of the authentication protocols specified are supported
Could not connect to X session manager: None of the authentication protocols specified are supported
Could not connect to X session manager: None of the authentication protocols specified are supported
GameAction [AppID 1572920, ActionID 1] : LaunchApp changed task to ProcessingInstallScript with ""
GameAction [AppID 1572920, ActionID 1] : LaunchApp changed task to SynchronizingCloud with ""
CAPIJobRequestUserStats - Server response failed 2
GameAction [AppID 1572920, ActionID 1] : LaunchApp changed task to SynchronizingControllerConfig with ""
GameAction [AppID 1572920, ActionID 1] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 1572920, ActionID 1] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 1572920, ActionID 1] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 1572920, ActionID 1] : LaunchApp continues with user response "CreatingProcess"
/bin/sh\0-c\0/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1572920 -- '/home/davidak/.local/share/Steam/steamapps/common/SuperTux/SuperTux.AppImage'\0
Game process added : AppID 1572920 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1572920 -- '/home/davidak/.local/share/Steam/steamapps/common/SuperTux/SuperTux.AppImage'", ProcID 817562, IP 0.0.0.0:0
chdir /home/davidak/.local/share/Steam/steamapps/common/SuperTux
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 1572920, ActionID 1] : LaunchApp changed task to WaitingGameWindow with ""
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 1572920, ActionID 1] : LaunchApp changed task to Completed with ""
dlopen(): error loading libfuse.so.2

AppImages require FUSE to run. 
You might still be able to extract the contents of this AppImage 
if you run it with the --appimage-extract option. 
See https://github.com/AppImage/AppImageKit/wiki/FUSE 
for more information
Game process removed: AppID 1572920 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=1572920 -- '/home/davidak/.local/share/Steam/steamapps/common/SuperTux/SuperTux.AppImage'", ProcID 817562 
Uploaded AppInterfaceStats to Steam
No cached sticky mapping in ActivateActionSet.No cached sticky mapping in ActivateActionSet.Installing breakpad exception handler for appid(steam)/version(1639697812)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install game
2. run game
3. see errors in terminal

### Expected behavior
games from steam should just work

### Additional context

People which use Steam as Flatpak also have issues. The game developers might use the steam runtime instead of AppImage, which might also fix this issue. Not sure if it's worth it to add this dependency now to support other games that potentially use AppImage.

https://www.gamingonlinux.com/2022/01/supertux-released-free-on-steam-an-open-source-classic/comment_id=217269

We can remove FUSE when not needed anymore.

### Notify maintainers
@jonringer

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.89, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.335130.386234e2a61, nixos-hardware, nixos-unstable-22.05pre346004.5aaed40d22f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155278
