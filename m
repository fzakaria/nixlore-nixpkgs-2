From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "The Stanley Parable" don't start on Steam
Date: Wed, 01 Feb 2023 15:12:10 +0000
Message-ID: <135298.c1412223872@nixpkgs.nixlore.dev>
In-Reply-To: <135298@nixpkgs.nixlore.dev>
References: <135298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135298#issuecomment-1412223872
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce that the game does not start.

```
GameAction [AppID 221910, ActionID 18] : LaunchApp changed task to ProcessingInstallScript with ""
GameAction [AppID 221910, ActionID 18] : LaunchApp changed task to SynchronizingCloud with ""
GameAction [AppID 221910, ActionID 18] : LaunchApp changed task to SynchronizingControllerConfig with ""
GameAction [AppID 221910, ActionID 18] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 221910, ActionID 18] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 221910, ActionID 18] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 221910, ActionID 18] : LaunchApp continues with user response "CreatingProcess"
/bin/sh\0-c\0/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=221910 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable/stanley' -game thestanleyparable\0
Game process added : AppID 221910 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=221910 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable/stanley' -game thestanleyparable", ProcID 836161, IP 0.0.0.0:0
chdir /home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 221910, ActionID 18] : LaunchApp changed task to WaitingGameWindow with ""
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 221910, ActionID 18] : LaunchApp changed task to Completed with ""
pid 836163 != 836162, skipping destruction (fork without exec?)
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
libGL error: MESA-LOADER: failed to open radeonsi: /home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable/bin/libstdc++.so.6: version `CXXABI_1.3.8' not found (required by /run/opengl-driver-32/lib/dri/radeonsi_dri.so) (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open radeonsi: /home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable/bin/libstdc++.so.6: version `CXXABI_1.3.8' not found (required by /run/opengl-driver-32/lib/dri/radeonsi_dri.so) (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open swrast: /home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable/bin/libstdc++.so.6: version `CXXABI_1.3.8' not found (required by /run/opengl-driver-32/lib/dri/swrast_dri.so) (search paths /run/opengl-driver-32/lib/dri, suffix _dri)
libGL error: failed to load driver: swrast
SDL video target is 'x11'
SDL video target is 'x11'

Failed to create GL context: Could not create GL context
Game process removed: AppID 221910 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=221910 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable/stanley' -game thestanleyparable", ProcID 836161 
ThreadGetProcessExitCode: no such process 836168
ThreadGetProcessExitCode: no such process 836167
ThreadGetProcessExitCode: no such process 836164
ThreadGetProcessExitCode: no such process 836162
Uploaded AppInterfaceStats to Steam
```

Also with Steam Linux Runtime:

```
GameAction [AppID 221910, ActionID 19] : LaunchApp changed task to ProcessingInstallScript with ""
GameAction [AppID 221910, ActionID 19] : LaunchApp changed task to SynchronizingCloud with ""
GameAction [AppID 221910, ActionID 19] : LaunchApp changed task to SynchronizingControllerConfig with ""
GameAction [AppID 221910, ActionID 19] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 221910, ActionID 19] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 221910, ActionID 19] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 221910, ActionID 19] : LaunchApp continues with user response "CreatingProcess"
/bin/sh\0-c\0/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=221910 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/run/media/davidak/476c15a0-7277-4427-b7e5-74ac022724bc/SteamLibrary/steamapps/common/SteamLinuxRuntime_soldier'/_v2-entry-point --verb=waitforexitandrun -- '/run/media/davidak/476c15a0-7277-4427-b7e5-74ac022724bc/SteamLibrary/steamapps/common/SteamLinuxRuntime'/scout-on-soldier-entry-point-v2 --  '/home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable/stanley' -game thestanleyparable\0
Game process added : AppID 221910 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=221910 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/run/media/davidak/476c15a0-7277-4427-b7e5-74ac022724bc/SteamLibrary/steamapps/common/SteamLinuxRuntime_soldier'/_v2-entry-point --verb=waitforexitandrun -- '/run/media/davidak/476c15a0-7277-4427-b7e5-74ac022724bc/SteamLibrary/steamapps/common/SteamLinuxRuntime'/scout-on-soldier-entry-point-v2 --  '/home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable/stanley' -game thestanleyparable", ProcID 838417, IP 0.0.0.0:0
chdir /home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 221910, ActionID 19] : LaunchApp changed task to WaitingGameWindow with ""
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
GameAction [AppID 221910, ActionID 19] : LaunchApp changed task to Completed with ""
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/davidak/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
pid 838423 != 838418, skipping destruction (fork without exec?)
pressure-vessel-wrap[838418]: W: Found more than one possible libdrm data directory from provider
/nix/store/yvc5i1akyd3i2p9diyldbfb6gh3p7cjr-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_hash_table_get_keys_as_array
Failed to load module: /nix/store/yvc5i1akyd3i2p9diyldbfb6gh3p7cjr-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/n4b52ykivq7rplxsn32cqiccbnnpad1c-glib-networking-2.74.0/lib/gio/modules/libgioenvironmentproxy.so: undefined symbol: g_simple_proxy_resolver_new
Failed to load module: /nix/store/n4b52ykivq7rplxsn32cqiccbnnpad1c-glib-networking-2.74.0/lib/gio/modules/libgioenvironmentproxy.so
/nix/store/n4b52ykivq7rplxsn32cqiccbnnpad1c-glib-networking-2.74.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_byte_array_steal
Failed to load module: /nix/store/n4b52ykivq7rplxsn32cqiccbnnpad1c-glib-networking-2.74.0/lib/gio/modules/libgiognutls.so
/nix/store/n4b52ykivq7rplxsn32cqiccbnnpad1c-glib-networking-2.74.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/n4b52ykivq7rplxsn32cqiccbnnpad1c-glib-networking-2.74.0/lib/gio/modules/libgiolibproxy.so
/nix/store/n4b52ykivq7rplxsn32cqiccbnnpad1c-glib-networking-2.74.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/n4b52ykivq7rplxsn32cqiccbnnpad1c-glib-networking-2.74.0/lib/gio/modules/libgiognomeproxy.so
/nix/store/i6cilmsnjqxr52m59wy2vjd5gx775dkw-gvfs-1.50.2/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/i6cilmsnjqxr52m59wy2vjd5gx775dkw-gvfs-1.50.2/lib/gio/modules/libgvfsdbus.so
/nix/store/i6cilmsnjqxr52m59wy2vjd5gx775dkw-gvfs-1.50.2/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/i6cilmsnjqxr52m59wy2vjd5gx775dkw-gvfs-1.50.2/lib/gio/modules/libgioremote-volume-monitor.so
pid 838568 != 838563, skipping destruction (fork without exec?)
pid 838573 != 838563, skipping destruction (fork without exec?)
pid 838614 != 838563, skipping destruction (fork without exec?)
libGL error: MESA-LOADER: failed to open radeonsi: /home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable/bin/libstdc++.so.6: version `CXXABI_1.3.8' not found (required by /usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu/dri/radeonsi_dri.so) (search paths /usr/lib/pressure-vessel/overrides/lib/x86_64-linux-gnu/dri:/usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu/dri, suffix _dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open radeonsi: /home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable/bin/libstdc++.so.6: version `CXXABI_1.3.8' not found (required by /usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu/dri/radeonsi_dri.so) (search paths /usr/lib/pressure-vessel/overrides/lib/x86_64-linux-gnu/dri:/usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu/dri, suffix _dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open swrast: /home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable/bin/libstdc++.so.6: version `CXXABI_1.3.8' not found (required by /usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu/dri/swrast_dri.so) (search paths /usr/lib/pressure-vessel/overrides/lib/x86_64-linux-gnu/dri:/usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu/dri, suffix _dri)
libGL error: failed to load driver: swrast
SDL video target is 'x11'
SDL video target is 'x11'

Failed to create GL context: Could not create GL context
Game process removed: AppID 221910 "/home/davidak/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=221910 -- /home/davidak/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/run/media/davidak/476c15a0-7277-4427-b7e5-74ac022724bc/SteamLibrary/steamapps/common/SteamLinuxRuntime_soldier'/_v2-entry-point --verb=waitforexitandrun -- '/run/media/davidak/476c15a0-7277-4427-b7e5-74ac022724bc/SteamLibrary/steamapps/common/SteamLinuxRuntime'/scout-on-soldier-entry-point-v2 --  '/home/davidak/.local/share/Steam/steamapps/common/The Stanley Parable/stanley' -game thestanleyparable", ProcID 838417 
ThreadGetProcessExitCode: no such process 838617
ThreadGetProcessExitCode: no such process 838616
ThreadGetProcessExitCode: no such process 838615
ThreadGetProcessExitCode: no such process 838563
ThreadGetProcessExitCode: no such process 838419
ThreadGetProcessExitCode: no such process 838418
Uploaded AppInterfaceStats to Steam
```

As a Workaround, you can use Proton (tested 7.0-5). I get heavy screen tearing and sometimes the game stutters when new content is loaded, so might not be the best experience.

---

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7, NixOS, 22.11 (Raccoon), 22.11.1777.cdead16a444`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Intel Core i9 9900K
AMD Radeon RX 6600 XT
32 GB DDR4 RAM
