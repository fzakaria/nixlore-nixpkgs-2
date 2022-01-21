From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Fri, 21 Jan 2022 07:52:38 +0000
Message-ID: <147557.c1018264189@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1018264189
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This means the user needs to be able to set it somewhere. Where?
> 
> Users could set it via the NixOS configuration, in their profile, maybe via the Wayland compositor (e.g. possible with Sway), etc.
> 
> > I think that's kind of out-of-scope for this PR?
> 
> I agree. We can document it but I'd say that part is up to the user. Plus I'd say the situation is the _same with `NIXOS_OZONE=1` as we should not set that by default either.

Actually, I disagree here. Unless there's an easy way to set different ozone values for different platforms, I'd rather keep it to wayland-specific. I sometimes switch between Wayland and X11 and I have no interest in testing ozone in X11 - and I could always do it manually if I wanted.

This is mostly a workaround to get hidpi working on Wayland.

So I'd like to restore the `=1` but maybe rename the env var to `NIXOS_OZONE_WAYLAND`?
