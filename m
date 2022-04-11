From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce4: option to disable xfce4-screensaver
Date: Mon, 11 Apr 2022 11:15:28 +0000
Message-ID: <168196.c1094923790@nixpkgs.nixlore.dev>
In-Reply-To: <168196@nixpkgs.nixlore.dev>
References: <168196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168196#issuecomment-1094923790
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you think it would make sense to make a standalone option for xfce4-screensaver to be enabled even on non-xfce (like slock can be enabled without dwm) and only have xfce.enable = true set this option to `lib.mkDefault true` ?

I am using i3lock-colors based on xss-lock for loginctl integration. If you use the XFCE daemons on a WM it can be useful to use XFCE's locker because it's already there, then after you setup another locker disable the XFCE locker to avoid conflicts.

I don't know if the xfce locker works without the XFCE daemons so I added an && condition to enable it by default
