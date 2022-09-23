From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: GameScope
Date: Fri, 23 Sep 2022 17:12:40 +0000
Message-ID: <162562.c1256458297@nixpkgs.nixlore.dev>
In-Reply-To: <162562@nixpkgs.nixlore.dev>
References: <162562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162562#issuecomment-1256458297
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BillHuang2001 I've tried your suggestion with extraPackages. Doesn't seem to work for me, even when chowning X11-lock:
```
GameAction [AppID 413150, ActionID 1] : LaunchApp changed task to Completed with ""
vulkan: selecting physical device 'AMD RADV RENOIR': queue family 1
vulkan: physical device supports DRM format modifiers
Fossilize INFO: Overriding serialization path: "/home/mihai/.local/share/Steam/steamapps/shadercache/413150/fozpipelinesv6/steamapprun_pipeline_cache".
vulkan: supported DRM formats for sampling usage:
vulkan:   0x34325241
vulkan:   0x34325258
vulkan:   0x3231564E
wlserver: [wayland] unable to lock lockfile /run/user/1000/gamescope-0.lock, maybe another compositor is running
wlserver: [wayland] unable to lock lockfile /run/user/1000/gamescope-1.lock, maybe another compositor is running
wlserver: Running compositor on wayland display 'gamescope-2'
wlserver: [backend/headless/backend.c:18] Starting headless backend
wlserver: [xwayland/server.c:92] Starting Xwayland on :1
ERROR: ld.so: object '/home/mihai/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Xwayland: symbol lookup error: /nix/store/jqbgmjrf1466acvbfzs50yp51hkb1xdj-libkrb5-1.20/lib/libcom_err.so.3: undefined symbol: k5_os_mutex_destroy, version krb5support_0_MIT
wlserver: [xwayland/server.c:247] Xwayland startup failed, not setting up xwm
Installing breakpad exception handler for appid(steam)/version(1663887315)
```
I still get krb5 errors and the game doesn't show up, but steam reports it as running.

Perhaps I missed a step?

Config is [here](https://github.com/fufexan/dotfiles/blob/main/hosts/io/default.nix#L104-L121).

EDIT: My bad, I was using `nixpkgs.config` but I was building my system with an explicit `pkgs` pass. Moving the override in the `pkgs` import solved the issue.

Sorry for necro-ing!
