From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-fprintd: init at unstable-20230130
Date: Sun, 10 Mar 2024 12:08:27 +0000
Message-ID: <226519.c1987204704@nixpkgs.nixlore.dev>
In-Reply-To: <226519@nixpkgs.nixlore.dev>
References: <226519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226519#issuecomment-1987204704
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, after we had https://github.com/swaywm/swaylock/pull/283 I was using it quite some time but it seems like https://github.com/SL-RU/swaylock-fprintd does not really get maintained/updated. We revived the feedback from a swaylock-maintainer (https://github.com/swaywm/swaylock/pull/283#issuecomment-1408344800) that even though I disagree as the feature-integration is very lose and would allow build without the feature/removing it in case of nobody will help with maintaining/issues (as there are plenty of people requesting/following along) to not wanting to maintain this so not merge it.

We came along with an alternative solution to make swaylock extensible by adding SIGUSR2 to indicate failed unlock and use the existing SIGUSR1 which unlocks the session for the case our external program records successful authentication. I gave it a shot [here](https://github.com/swaywm/swaylock/pull/311) and @lilyinstarlight followed up with a better (my C-skills are very rudimentary) implementation, which sadly got rejected again by the maintainer: https://github.com/swaywm/swaylock/pull/324#issuecomment-1802265099

Now there is swaylock-effects which we build from https://github.com/jirutka/swaylock-effects after https://github.com/mortie/swaylock-effects got unmaintained and has an open PR again https://github.com/jirutka/swaylock-effects/pull/49 which seems to be considered. But this is also not optimal (from my POV) as the latest version there is also already building against an older swaylock release from a commit shortly before swaylock-v1.7.1 release.

From my personal result I have ditched sway entirely due to this and other issues and switched to gnome-wayland but considering Hyprland (with hyprlock, or if I get it working gdm or greetd which I use for login if I can get it working as lockscreen somehow - not looked into it so far)
