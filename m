From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications over-scaled on HiDPI display
Date: Mon, 31 Aug 2020 10:59:21 +0000
Message-ID: <96055.c683709775@nixpkgs.nixlore.dev>
In-Reply-To: <96055@nixpkgs.nixlore.dev>
References: <96055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96055#issuecomment-683709775
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, just Dolphin and Konsole have the issue, which can be most common used apps.

I also have overscaling in window title bars and desktop panels, but in both those places, only the fonts are overscaled, not icons as in other applications.

> QT_AUTO_SCREEN_SCALE_FACTOR=0 results in normal (expected) scale. 1 or unset cause overscale. Maybe it's on by default now?

It is off by default on my desktop, and I still see overscaling. :thinking: 

`QT_SCREEN_SCALE_FACTORS` is supposed to take a list of display names and scale factors; I don't know what happens when it's set to a single number, but that's not how it's supposed to be used. This is the environment variable that the System Settings module sets, for example. It ignores DPI and overrides `QT_AUTO_SCREEN_SCALE_FACTOR`.
