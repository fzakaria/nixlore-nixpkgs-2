From: "ahdyt" <ahdyt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Mon, 19 Apr 2021 03:32:40 +0000
Message-ID: <91218.c822142127@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-822142127
X-GitHub-Login: ahdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Just to add a datapoint here: I use Firefox and screen sharing on sway (nixos-unstable) does not work ootb, but suggested by @primeos "hack" (`/path/to/xdg-desktop-portal -v -r`) works -- thanks a lot, @primeos! (I spent hell a lot of time before found this). I also seem to have to restart the portal-wlr and portal services first: after logining in sway I have portal-wlr dead for some reason (after a manual restart it's ok), and because of that portal has some issues (again, after restarting both, seem to work ok).
> > Needless to say, I would be very grateful if someone could fix this.
> 
> different case in mine, I just need to enable portal in config(tho I didn't check what's that options doing)
> 
> ```
>  xdg.portal.enable = true;
>  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-wlr ];
>  
>     environment.sessionVariables = {
>       MOZ_ENABLE_WAYLAND = "1";
>       XDG_CURRENT_DESKTOP = "sway"; # https://github.com/emersion/xdg-desktop-portal-wlr/issues/20
>       XDG_SESSION_TYPE = "wayland"; # https://github.com/emersion/xdg-desktop-portal-wlr/pull/11
>     };
> ```
> 
> and then replace the running portal with wlr version
> 
> ```
> /nix/store/v09agnrh58lgxyrpja0ajn30804jhmib-xdg-desktop-portal-wlr-e103e120e20e83acec5b66ce4cd33a0eb86df0b0/libexec/xdg-desktop-portal-wlr -r
> ```

this will make it works on every apps/packages, firefox, chromium, obs, etc.
