From: "aou" <aou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Thu, 15 Sep 2022 18:37:44 +0000
Message-ID: <165188.c1248464449@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1248464449
X-GitHub-Login: aou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moritzschaefer Oh yeah, that actually works to some extent, but I thought this recent work was separate -- I'm able to run the following on the non-pr branch:
```
xrandr --setprovideroutputsource NVIDIA-G0 modesetting && \
xrandr --auto && \
xrandr --fb 4480x1440 --output eDP-1 --mode 1920x1200 --pos 2560x0
```
Which works, with some limitations -- can't set HDMI as primary, for instance. Moreover, I was under the (possibly mistaken) impression that reverse *sync* is doing kind of the inverse of reverse offloading, so NVIDIA-G0 would be the source and the iGPU would be the sink. However, that order of parameters results in an xrandr error.

I thought perhaps this work would allow the nvidia GPU to do all the rendering, and output to (or maybe include?) the iGPU-connected internal display.
