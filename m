From: "niscolas" <niscolas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Tue, 11 Jul 2023 03:44:24 +0000
Message-ID: <199024.c1630062852@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-1630062852
X-GitHub-Login: niscolas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this can help, but I was having a similar problem.
Whenever I ran any `xrandr` command for the second time (example: ran `xrandr --auto` and then wanted just my external display and ran `xrandr <external-display-options...>`) X crashed.
My solution was to add a xserver config to my `configuration.nix`. (This one worked for me)
```
  services.xserver.config = ''
      Section "ServerLayout"
        Identifier "layout"
        Screen "nvidia" 0 0
      EndSection

      Section "Module"
          Load "modesetting"
          Load "glx"
      EndSection

      Section "Device"
        Identifier "nvidia"
        Driver "nvidia"
        BusID "PCI:1:0:0"
        Option "AllowEmptyInitialConfiguration"
      EndSection

      Section "Device"
        Identifier "intel"
        Driver "modesetting"
        Option "AccelMethod" "sna"
      EndSection

      Section "Screen"
        Identifier     "nvidia"
        Device         "nvidia"
        DefaultDepth    24
        Option         "AllowEmptyInitialConfiguration"
        SubSection     "Display"
          Depth       24
          Modes      "nvidia-auto-select"
        EndSubSection
      EndSection

      Section "Screen"
        Identifier "intel"
        Device "intel"
      EndSection
 '';
```
