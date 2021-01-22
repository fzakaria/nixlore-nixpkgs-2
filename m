From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Fri, 22 Jan 2021 09:49:09 +0000
Message-ID: <100655.c765281871@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-765281871
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, i rebuilt my system with your changes to nixpkgs, turned on `programs.steam.enable`, and replaced `.steam/root/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/{bin,lib}` with the results of the `nixos-buildable` branch of steam-runtime-tools, but when i try to run rocket league with proton 5.13-5 it exits immediately with this log:

```
Starting app 252950
ERROR: ld.so: object '/home/ash/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Loaded Config for Local Selection Path for App ID 252950, Controller 4: /home/ash/.local/share/Steam/steamapps/workshop/content/241100/1587909035/966483288118316973_legacy.bin
ERROR: ld.so: object '/home/ash/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/ash/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Loaded Config for Local Selection Path for App ID 252950, Controller 4: /home/ash/.local/share/Steam/steamapps/workshop/content/241100/1587909035/966483288118316973_legacy.bin
>>> Adding process 1080 for game ID 252950
GameAction [AppID 252950, ActionID 5] : LaunchApp changed task to WaitingGameWindow with ""
pid 1084 != 1081, skipping destruction (fork without exec?)
/home/ash/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/bin/pressure-vessel-adverb: error while loading shared libraries: libgmodule-2.0.so.0: cannot open shared object file: No such file or directory
GameAction [AppID 252950, ActionID 5] : LaunchApp changed task to Completed with ""
>>> Adding process 1081 for game ID 252950
>>> Adding process 1082 for game ID 252950
Game removed: AppID 252950 "", ProcID 1080 
Uploaded AppInterfaceStats to Steam
Exiting app 252950
```

i'm guessing i was supposed to build the soldier runtime myself with the `ld-preload-nixos` branch, but i'm not sure how to do that.

edit: also switched to the `client_beta` branch of the soldier runtime in steam and applied your patch to `_v2-entry-point` but it gives the same error.
