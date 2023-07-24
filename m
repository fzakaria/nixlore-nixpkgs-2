From: "pjstadig" <pjstadig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xfce: add environment.xfce.excludePackages option
Date: Mon, 24 Jul 2023 10:30:20 +0000
Message-ID: <245105.c1647647301@nixpkgs.nixlore.dev>
In-Reply-To: <245105@nixpkgs.nixlore.dev>
References: <245105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245105#issuecomment-1647647301
X-GitHub-Login: pjstadig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question!

XFCE is more modular than most desktops, which makes it good for use with a different window manager (which is what I'm doing), but the line that is causing me problems is this https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/xfce.nix#L117

I have `noDesktop` set to true, but I am also installing `xfce4-panel` and `xfce4-pulseaudio-plugin`, but the module is also installing `xfce4-volumed-pulse`. I was on the fence about adding a change to split `noDesktop` into `enablePanel` and `enableXfdesktop` or something, so I could turn off `xfdesktop` and keep `xfce4-panel`.

I'm happy to put up a PR for that. I'm also happy to add the exclusion to `systemd.packages` (which I think makes sense), or I could do both!
