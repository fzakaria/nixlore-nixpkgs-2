From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Sat, 10 Jan 2026 04:40:09 +0000
Message-ID: <160923.c3731817837@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-3731817837
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That should work, but risks the same problem recurring in other services.
> 
> This doesn't strike me as a situation where NixOS is in any way forced to deviate from established convention, and I would rather we not do so gratuitously. If you think DEs (e.g. Plasma) are wrong to pass through PATH, and/or xdg-desktop-portal shouldn't rely on them doing so, then that issue should be raised upstream, not second-guessed in NixOS configuration defaults to the detriment of users.

In some sense, what surprises me is the lack of a generic way to say "pass these environment variables to this (type of) unit, and this unit only". That, actually, feels like a deficiency in systemd to me. The more I look into this, the entire systemd activation environment *concept* feels like a hack, particularly because it affects all units.

I did have the thought of engineering a system where you could pass `NIXOS_XDG_PORTAL_ENV_*` and the unit would strip the prefix. You could replicate that for other services as needed. But, I'd argue against it for this particular PR because I wouldn't want to turn a years old "Fix Firefox opening in xdg portal" bug into "[RFC] arguably overengineered protocol to pass arbitrary environment variables to systemd units".

Here's my current thinking, though I'd go with any of these that people find acceptable:

1. I would personally not oppose passing PATH to all systemd units if people agreed on that solution. That is what I think most DEs in nixpkgs do.
2. Yet, I do find the concerns @eclairevoyant raises significant enough, particularly in the NixOS context where we play a lot with different PATH in different settings. It is actually not reasonable, in my opinion, to say that a DE path should be allowed to affect random systemd units. They are designed to be hermetic by default; the portal is special because its *specific job* is to be non-hermetic. IOW, I think the portal really is the odd case here, and this may not be needed for other units (but am willing to be convinced otherwise).
3. Thus, after realizing the wider than I thought impact of dbus-update-activation-environment (this is what shifted my thinking), I also dislike using it to pass PATH to the units. I would probably dislike it in other distributions too, but I think it's likely worse for NixOS. The impact for other distributions is lower because they would have /usr/bin in the path anyway.
4. Nevertheless, I prefer whichever solution gets the social seal of approval, because I do think it would be also ridiculous and break the principle of least surprise to have common browsers and agents randomly fail to work in different DEs based on tastes of packagers, and because I think it's time this gets fixed.
