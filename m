From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop muxless nvidia card don't work with 2 displays on PRIME Offload
Date: Mon, 26 Sep 2022 11:54:16 +0000
Message-ID: <189378.c1257918060@nixpkgs.nixlore.dev>
In-Reply-To: <189378@nixpkgs.nixlore.dev>
References: <189378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189378#issuecomment-1257918060
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AdsonCicilioti also took me a loong while to figure out the necessity for the xrandr call. I use `xrandr --setprovideroutputsource 1 0`, but your call works as well.

Unfortunately, I experience X crashes when I change the display configuration. When I first switch on a screen (`xrandr --output DP-1-2.3 --auto --left-of eDP-1`), everything works fine, but when I modify the configuration, including when I switch off the screen (`xrandr --output DP-1-2.3 --off`), my X Server crashes. I have so far not been able to find any debug logs that help pinpoiting the source of the crash.

This crashing behaviour is replicable in both KDE and EXWM.

Did you (@AdsonCicilioti) experience crashes at any point experimenting with xrandr and your muxless nvidia card? I'm running on a Thinkpad X1 Extreme G4
