From: "AdsonCicilioti" <AdsonCicilioti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop muxless nvidia card don't work with 2 displays on PRIME Offload
Date: Sun, 18 Sep 2022 21:34:28 +0000
Message-ID: <189378.c1250391078@nixpkgs.nixlore.dev>
In-Reply-To: <189378@nixpkgs.nixlore.dev>
References: <189378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189378#issuecomment-1250391078
X-GitHub-Login: AdsonCicilioti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I achieved it using an TWM (Tiling Window Manager) and an X init.

Putting a `xrandr` command before call the TWM session:

```
xrandr --setprovideroutputsource 1 0

# AND

xrandr --output HDMI-1-0 --primary --mode 1920x1080 --pos 1920x0 --rotate normal --output eDP-1 --mode 1920x1080 --pos 0x0 --rotate normal
```
