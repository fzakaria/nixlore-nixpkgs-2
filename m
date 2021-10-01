From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carla: do not double-wrap
Date: Fri, 01 Oct 2021 07:11:20 +0000
Message-ID: <140117.c931968828@nixpkgs.nixlore.dev>
In-Reply-To: <140117@nixpkgs.nixlore.dev>
References: <140117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140117#issuecomment-931968828
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work, however the result is not really the expected one and is a regression compared to https://github.com/NixOS/nixpkgs/pull/117880. In fact the problem is not that it's doubled wrapped (the second wrapper was in fact a wrapper coming directly from carla, not nix), but that it's just wrapped. And the package is still wrapped, as before (it may be "better wrapped", no idea, but the number of wrappers is the same at least):
```
[nix-shell:~/.cache/nixpkgs-review/pr-140117]$ cat $(which carla)
...
exec -a "$0" "/nix/store/mxfaf7l10w8390y5x4vyn8dafxqi8wzw-carla-2.4.0/bin/.carla-wrapped"  "$@"
[nix-shell:~/.cache/nixpkgs-review/pr-140117]$ cat /nix/store/mxfaf7l10w8390y5x4vyn8dafxqi8wzw-carla-2.4.0/bin/.carla-wrapped
...
exec $PYTHON "$INSTALL_PREFIX"/share/carla/carla --with-appname="$0" --with-libprefix="$INSTALL_PREFIX" "$@"
```
See the `--with-appname="$0"`: it's being replaced by `.carla-wrapped` at run time, like the old version, so the issue is still there when I follow this procedure https://github.com/jackaudio/new-session-manager/issues/73:

![image](https://user-images.githubusercontent.com/2164118/135578041-58b80074-5933-41ce-9814-1d1933fedf12.png)
 
As you can see many "carla" instances are spawned, to be precise a new one appears everytime . That said, this time the result is a bit different compared to before: the first instance does save the instance, no idea why (maybe new-session-manager improved something recently?) but I'm not sure what is means to have multiple carla launched in parallel with different configurations. However the fact that it spawns many instances is anyway a problem.

I tried again https://github.com/NixOS/nixpkgs/pull/117880 and the problem does not appear. The only problem there is that it does not patch all carla executables. I guess one should grep and replace appropriately all `--with-appname="$0"` with ``--with-appname="NAMEOFTHEEXECUTABLEBEFOREWRAPPER"`` in the patch phase.
