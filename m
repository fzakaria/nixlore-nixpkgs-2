From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09][21.03] PRIME render offload doesn't work on latest builds
Date: Fri, 03 Dec 2021 16:19:51 +0000
Message-ID: <98942.c985650540@nixpkgs.nixlore.dev>
In-Reply-To: <98942@nixpkgs.nixlore.dev>
References: <98942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98942#issuecomment-985650540
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My previous investigations might be incorrect because I assumed the choice between wayland and x11 was constant when no changes was made to the system.

This is apparently not true on my system, with this conf:
```
services.xserver.enable = true;
services.xserver.displayManager = {
    gdm = {
      enable = true;
      wayland = true;
   };
  defaultSession = "gnome"; # means gnome-wayland
};
services.xserver.desktopManager.gnome.enable = true;
```
I get:
- wayland when booting, then after `systemctl restart display-manager.service`
- x11, then after  `systemctl restart display-manager.service`
- wayland..
- x11
- wayland
- x11
- ...

So this is not random, after an
- even number of `display-manager` launches, I get wayland
- odd number of `display-manager` launches, I get x11 

Am I the only one being cursed by this?

EDIT:
doing `systemctl stop display-manager.service && sleep 2 && systemctl start display-manager.service` instead of restarting solves this issue...
