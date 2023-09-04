From: "cscutcher" <cscutcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Mon, 04 Sep 2023 14:00:48 +0000
Message-ID: <199024.c1705324834@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-1705324834
X-GitHub-Login: cscutcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same problem I think, and have been consistently since I got X running on this laptop (a `ThinkPad P1 Gen 5` with `NVIDIA Corporation GA107GLM [RTX A1000 Laptop GPU]`). 

Any change to layout, or plugging/unplugging a display seems to trigger X to crash. (The plugging/unplugging in my case might only trigger the issue due to `grobi` likely attempting to switch to a different layout when it detects the unplug). 

I don't *believe I'm using **reverse** sync, not intentionally anyway.

```nix
    hardware.nvidia.prime = {
      sync.enable = false;
      reverseSync.enable = false;
      offload.enable = true;
      offload.enableOffloadCmd = true;
    };

```

I played around today with what @niscolas shared. Despite being presumably for a reverse-sync setup, I wondered if there was any magic sauce in other parts of the definition. Unfortunately, didn't have much luck, although in all my experiments I was just adding that config to `services.xserver.config` leaving the rest of my config unchanged, and as I understand it, this will append to the `xorg.conf` rather than replace it. 

In the docs it says;

>           In Xorg configs the last config entries take precedence, so you
>           may want to use ‘lib.mkAfter’ on this option to override NixOS’s
>           defaults.

So I was hopeful I might get lucky, despite only adding to the existing config, but nothing seemed to work.

As with @MagicRB, I'm also at a bit of a loss at what to try next. Searching around, I only keep rediscovering @MagicRB 's worthy attempts to debug the issue, although there doesn't feel like there's much to go on when searching. (At the very least, there's solace in knowing we're not alone in our woes!)

For my use-case I mostly keep the thing docked and use the internal and external monitor, so fortunately it doesn't cause problems often, but it is frustrating when I want to go mobile without restarting X. I'm not particularly tied to `offload` mode, but I had a hell of a time to get any of the variants working at all when I first set things up earlier this year.
