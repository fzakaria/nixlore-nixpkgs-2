From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: GameScope
Date: Sat, 27 Aug 2022 17:09:46 +0000
Message-ID: <162562.c1229229178@nixpkgs.nixlore.dev>
In-Reply-To: <162562@nixpkgs.nixlore.dev>
References: <162562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162562#issuecomment-1229229178
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gdm with gnome wayland here. In my case `/tmp/.X11-unix` is owned by root, and gamescope just exit with the same error.
> After I made the current user the owner, gamescope made some progress, and but exit with the follow error:
> ```
> wlserver: [backend/headless/backend.c:82] Creating headless backend
> wlserver: Running compositor on wayland display 'gamescope-0'
> wlserver: [backend/headless/backend.c:18] Starting headless backend
> wlserver: [xwayland/server.c:92] Starting Xwayland on :2
> Xwayland: symbol lookup error: /nix/store/76pa9pv4fkwl68ybl3lphcyrrmwyx45j-libkrb5-1.20/lib/libcom_err.so.3: undefined symbol: k5_os_mutex_destroy, version krb5support_0_MIT
> wlserver: [xwayland/server.c:247] Xwayland startup failed, not setting up xwm
> ```
> Maybe it's xwayland's issue?

Is `kdr5` propagated into the environment? https://github.com/NixOS/nixpkgs/pull/83645 had a seemingly similar issue fixed with that. Might need to add it to steams chroot env if it isn't already.
