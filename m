From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Fri, 19 Jan 2024 17:31:39 +0000
Message-ID: <199024.c1900813804@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-1900813804
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if this can help, but I was having a similar problem. Whenever I ran any `xrandr` command for the second time (example: ran `xrandr --auto` and then wanted just my external display and ran `xrandr <external-display-options...>`) X crashed. My solution was to add a xserver config to my `configuration.nix`. (This one worked for me)
>
> ```
>   services.xserver.config = ''
>       Section "ServerLayout"
>         Identifier "layout"
>         Screen "nvidia" 0 0
>       EndSection
> 
>       Section "Module"
>           Load "modesetting"
>           Load "glx"
>       EndSection
> 
>       Section "Device"
>         Identifier "nvidia"
>         Driver "nvidia"
>         BusID "PCI:1:0:0"
>         Option "AllowEmptyInitialConfiguration"
>       EndSection
> 
>       Section "Device"
>         Identifier "intel"
>         Driver "modesetting"
>         Option "AccelMethod" "sna"
>       EndSection
> 
>       Section "Screen"
>         Identifier     "nvidia"
>         Device         "nvidia"
>         DefaultDepth    24
>         Option         "AllowEmptyInitialConfiguration"
>         SubSection     "Display"
>           Depth       24
>           Modes      "nvidia-auto-select"
>         EndSubSection
>       EndSection
> 
>       Section "Screen"
>         Identifier "intel"
>         Device "intel"
>       EndSection
>  '';
> ```
the reason why this helps is because it forces the system into prime output no matter what NixOS says so the intel gpu is serving only as display out. Just tried it out and it does indeed help but running always on the nvidia gpu has its own share of problems (like gamescope not working, thank you nvidia, we love you)
