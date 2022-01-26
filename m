From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Wed, 26 Jan 2022 21:56:50 +0000
Message-ID: <147557.c1022639465@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1022639465
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I'd like to restore the =1 but maybe rename the env var to NIXOS_OZONE_WAYLAND?

I'm not really a fan of it (feels like a step backward but I get the reasoning behind it) but I'm also not objecting.
I'd certainly rename it to `NIXOS_OZONE_WAYLAND` though (even if that's a bit long).

> IMHO we don't need a more generic system because Ozone is still experimental

Ozone itself should be stable. AFAIK Ozone/X11 is currently the default and the legacy X11 code was already removed a couple of months ago. I never thought about this but `--enable-features=UseOzonePlatform` obviously shouldn't be required then anymore. https://chromium.googlesource.com/chromium/src/+/HEAD/docs/ozone_overview.md does confirm that.

> So is this good to merge as-is?

I'd rename it to `NIXOS_OZONE_WAYLAND` like you've suggested. Otherwise the name is too generic and misleading (Ozone is just an abstraction layer). And if you don't mind we should try to drop `--enable-features=UseOzonePlatform` then.

Edit: Seems like this was the final CL to drop `use_x11` but Ozone/X11 was already the default at that point: https://chromium-review.googlesource.com/c/chromium/src/+/3295551
