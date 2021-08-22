From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "The Stanley Parable" don't start on Steam
Date: Sun, 22 Aug 2021 14:44:17 +0000
Message-ID: <135298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135298
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
/bin/sh\0-c\0/home/kevincox/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=221910 -- '/home/kevincox/.local/share/Steam/steamapps/common/The Stanley Parable/stanley' -game thestanleyparable\0
Game update: AppID 221910 "", ProcID 48773, IP 0.0.0.0:0
ERROR: ld.so: object '/home/kevincox/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Starting app 221910
>>> Adding process 48773 for game ID 221910
GameAction [AppID 221910, ActionID 1] : LaunchApp changed task to WaitingGameWindow with ""
GameAction [AppID 221910, ActionID 1] : LaunchApp changed task to Completed with ""
ERROR: ld.so: object '/home/kevincox/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/kevincox/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
pid 48775 != 48774, skipping destruction (fork without exec?)
ERROR: ld.so: object '/home/kevincox/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/kevincox/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/kevincox/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
libGL error: MESA-LOADER: failed to open radeonsi: /home/kevincox/.local/share/Steam/steamapps/common/The Stanley Parable/bin/libstdc++.so.6: version `CXXABI_1.3.8' not found (required by /run/opengl-driver-32/lib/dri/radeonsi_dri.so) (search paths /run/opengl-driver-32/lib/dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open swrast: /home/kevincox/.local/share/Steam/steamapps/common/The Stanley Parable/bin/libstdc++.so.6: version `CXXABI_1.3.8' not found (required by /run/opengl-driver-32/lib/dri/swrast_dri.so) (search paths /run/opengl-driver-32/lib/dri)
libGL error: failed to load driver: swrast
>>> Adding process 48774 for game ID 221910
>>> Adding process 48776 for game ID 221910
SDL video target is 'x11'
SDL video target is 'x11'

Failed to create GL context: Could not create GL context
>>> Adding process 48777 for game ID 221910
>>> Adding process 48778 for game ID 221910
Game removed: AppID 221910 "", ProcID 48773 
Uploaded AppInterfaceStats to Steam
Exiting app 221910
No cached sticky mapping in ActivateActionSet.Installing breakpad exception handler for appid(steam)/version(1626824053)
Installing breakpad exception handler for appid(steam)/version(1626824053)
```

### Steps To Reproduce

Install and Launch The Stanley Parable on Steam.

### Expected behavior
A clear and concise description of what you expected to happen.

### Additional context

Previous occurrence: https://github.com/NixOS/nixpkgs/issues/92572

Fix: `rm ~/'.local/share/Steam/steamapps/common/The Stanley Parable/bin/libstdc++.so.6'`

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre309670.253aecf69ed"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: steam
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135298
