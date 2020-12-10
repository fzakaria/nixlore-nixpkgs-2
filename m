From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam can't run Cyberpunk 2077 via Proton 5.13 (even though it should)
Date: Thu, 10 Dec 2020 17:44:19 +0000
Message-ID: <106571.c742680925@nixpkgs.nixlore.dev>
In-Reply-To: <106571@nixpkgs.nixlore.dev>
References: <106571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106571#issuecomment-742680925
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm likely seeing the same issues with Among Us on Proton 5.13.

One is this:
> /nix/store/p4sq0bv6i0nm3na8k3gzam9xk8mjcn9n-gvfs-1.46.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_new
Failed to load module: /nix/store/p4sq0bv6i0nm3na8k3gzam9xk8mjcn9n-gvfs-1.46.1/lib/gio/modules/libgioremote-volume-monitor.so

Another, probably worse, is this:
> /home/hexa/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/bin/pressure-vessel-adverb: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory

Full terminal spew
<pre>
GameAction [AppID 945360, ActionID 2] : LaunchApp changed task to ProcessingInstallScript with ""
_v2-entry-point[629]: STEAM_COMPAT_APP_ID=945360
_v2-entry-point[629]: STEAM_COMPAT_SESSION_ID=ec2599f99be1ea68
_v2-entry-point[629]: XDG_RUNTIME_DIR=/run/user/1000
_v2-entry-point[628]: STEAM_COMPAT_APP_ID=945360
_v2-entry-point[628]: STEAM_COMPAT_SESSION_ID=ec2599f99be1ea68
_v2-entry-point[628]: XDG_RUNTIME_DIR=/run/user/1000
/nix/store/p4sq0bv6i0nm3na8k3gzam9xk8mjcn9n-gvfs-1.46.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_new
Failed to load module: /nix/store/p4sq0bv6i0nm3na8k3gzam9xk8mjcn9n-gvfs-1.46.1/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/p4sq0bv6i0nm3na8k3gzam9xk8mjcn9n-gvfs-1.46.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_new
Failed to load module: /nix/store/p4sq0bv6i0nm3na8k3gzam9xk8mjcn9n-gvfs-1.46.1/lib/gio/modules/libgvfsdbus.so
/nix/store/z7wjvx0q2allrs5ka9xphbm93r89izgy-dconf-0.38.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_type_ensure
Failed to load module: /nix/store/z7wjvx0q2allrs5ka9xphbm93r89izgy-dconf-0.38.0-lib/lib/gio/modules/libdconfsettings.so
x86_64-linux-gnu-capsule-capture-libs: code 2: open "/etc/ld.so.cache": No such file or directory
pressure-vessel-wrap[646]: Child process exited with code 1
ln: failed to create symbolic link '/tmp/SteamPVSockets.euXY5x/SteamLinuxRuntime.ec2599f99be1ea68/socket' -> '': No such file or directory
/nix/store/p4sq0bv6i0nm3na8k3gzam9xk8mjcn9n-gvfs-1.46.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_new
Failed to load module: /nix/store/p4sq0bv6i0nm3na8k3gzam9xk8mjcn9n-gvfs-1.46.1/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/p4sq0bv6i0nm3na8k3gzam9xk8mjcn9n-gvfs-1.46.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_new
Failed to load module: /nix/store/p4sq0bv6i0nm3na8k3gzam9xk8mjcn9n-gvfs-1.46.1/lib/gio/modules/libgvfsdbus.so
/nix/store/z7wjvx0q2allrs5ka9xphbm93r89izgy-dconf-0.38.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_type_ensure
Failed to load module: /nix/store/z7wjvx0q2allrs5ka9xphbm93r89izgy-dconf-0.38.0-lib/lib/gio/modules/libdconfsettings.so
x86_64-linux-gnu-capsule-capture-libs: code 2: open "/etc/ld.so.cache": No such file or directory
pressure-vessel-wrap[672]: Child process exited with code 1
ln: failed to create symbolic link '/tmp/SteamPVSockets.euXY5x/SteamLinuxRuntime.ec2599f99be1ea68/socket' -> '': No such file or directory
src/clientdll/installscript_posix.cpp (419) : Assertion Failed: Standalone evaluator returned error code for app 945360
src/clientdll/installscript_posix.cpp (419) : Assertion Failed: Standalone evaluator returned error code for app 945360
GameAction [AppID 945360, ActionID 2] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 945360, ActionID 2] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 945360, ActionID 2] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 945360, ActionID 2] : LaunchApp continues with user response "CreatingProcess"
Game update: AppID 945360 "", ProcID 692, IP 0.0.0.0:0
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Starting app 945360
>>> Adding process 692 for game ID 945360
GameAction [AppID 945360, ActionID 2] : LaunchApp changed task to WaitingGameWindow with ""
pid 695 != 693, skipping destruction (fork without exec?)
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 945360, ActionID 2] : LaunchApp changed task to Completed with ""
_v2-entry-point[693]: STEAM_COMPAT_APP_ID=945360
_v2-entry-point[693]: STEAM_COMPAT_SESSION_ID=ec2599f99be1ea68
_v2-entry-point[693]: XDG_RUNTIME_DIR=/run/user/1000
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
/home/hexa/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/bin/pressure-vessel-adverb: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
ERROR: ld.so: object '/home/hexa/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
/home/hexa/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/bin/pressure-vessel-adverb: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
>>> Adding process 693 for game ID 945360
>>> Adding process 694 for game ID 945360
>>> Adding process 696 for game ID 945360
Game removed: AppID 945360 "", ProcID 692
Uploaded AppInterfaceStats to Steam
Exiting app 945360
No cached sticky mapping in ActivateActionSet.
</pre>
