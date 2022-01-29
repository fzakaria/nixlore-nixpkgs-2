From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Sat, 29 Jan 2022 01:59:06 +0000
Message-ID: <156858.c1024806034@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1024806034
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't understand the downside of compiling systemd with polkit
> 
> Quite obviously it breaks logind functionality. That's why the tests are suddenly broken. This isn't a Wayland or seatd issue - it's a logind regression. Do we really want to break the user login flow on desktop systems?
> 
> If you find another solution that's fine by me but I don't think we want a regression that prevents users from starting their graphical session (based on the tests that clearly seems to be the case - I didn't test this manually though).

I don't believe that is part of the fight I'm willing to fight in this PR. I recognize that polkit is useful in setups with interactive usage, especially desktop systems, which is why I added a polkit enabler to sway in [`09798ce` (#156858)](https://github.com/NixOS/nixpkgs/pull/156858/commits/09798ce5692ae1a7f482851621caa3a0d1072e8b). If it doesn't come through sway, then it comes via cups or networkmanager.

Does that make sense from your POV?
