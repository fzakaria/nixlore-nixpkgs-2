From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Tue, 10 May 2022 17:43:15 +0000
Message-ID: <172299.c1122689411@nixpkgs.nixlore.dev>
In-Reply-To: <172299@nixpkgs.nixlore.dev>
References: <172299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299#issuecomment-1122689411
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be good to check they at least run on x11, sdl compat repo suggests some apps may need env flags?

We need to cover a few different scenarios:

a. Packages that build and run without any changes
b. Packages that require patching in order to build
c. Packages that require patching to run
d. Packages that just straight-up don’t work with SDL_compat

The changes to rott is just an example of what might be needed but we essentially need to go through every package to see if things work. It’s quite a bit of work.

> Not sure need to sort if they work on Wayland since they never did before,

They worked fine using xwayland.

> although some may need to force the x11 video driver, for example.

SDL2 will by default run using xwayland. It has to be configured via SDL_VIDEODRIVER in order to enable wayland mode. I think it makes sense to just follow SDL upstream here. At some point, they will switch to wayland by default, and we just follow. Of course people can still force it if they want to.

> Also games/wargus/stratagus I think you want (lib.getDev SDL) not (lib.getDev) SDL.

Ah, thanks. Fixed.
