From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Thu, 14 Sep 2023 16:18:03 +0000
Message-ID: <255023.c1719759162@nixpkgs.nixlore.dev>
In-Reply-To: <255023@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#issuecomment-1719759162
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > don't think this makes much sense to ship together in the same derivation, it's pretty standalone (and should really be in a separate repo upstream, it's an accident of history that it's not).
> 
> It is? The README explicitly states that it is intended to run on the very same host; I don't know anything about the repo except for whats public there.

Yeah it is intended to run on the same host, but tailscale has a bunch of those kinds of tools that exist as separate repos. Derivations should try to capture a piece of software someone wants to install, independently of how it's shipped upstream. If it makes sense to install Tailscale and not nginx-auth, within reason it should be possible to do that.

As you say, nginx-auth without tailscale doesn't make much sense, but there's a lot of software like that which still ends up packaged as multiple derivations: if I install a gnome plugin without also installing gnome, it's reasonable to say it won't work :)

In this case, IMO the key thing is that nginx-auth is a daemon, so we probably want a nixos module for it. And in that case, enabling the nginx-auth nixos module can either install tailscale automagically, or at least warn/complain that it won't work without tailscale, so the admin is informed of the extra decision they need to make.

> 
> > I would make this into a separate derivation. It wouldn't be the only software that only works if other stuff is on the system (e.g. any web stuff that needs a database), and a nixos module for nginx-auth can manage toggling the right deps.
> 
> Yeah, the module would be the next step. ;)
> 
> Anyways, it's a separate derivation now. Still had to add it to all-packages because it needs Go 1.21 to build (same as the rest of tailscale)
