From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Sun, 11 Dec 2022 16:01:43 +0000
Message-ID: <205399.c1345591384@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1345591384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure we should revert this. I actually disabled this explicitly after being surprised by its default just like @rapenne-s.

but then you are not using avahi and could disable it entirely. I am using avahi frequently and after the recent nixos-unstable network discovery just broke and debugging that is not straight forward. I am expecting that in the next days there will be many more people confused why avahi does no longer work.

> Why is this service different in that it should default to true?

For most other services it is obvious if the firewall is closed because you cannot connect to it and you'll receive an error. In avahi the service you want to connect to eg a printer just does not appear in the list of devices. It is not obvious to end users why this is the case and how to get things working. Also the most common usecase for avahi is to discover devices in your local network and that should just work when you enable the avahi service. Anyone using avahi needs to set this option to properly use avahi, so it should be by default true, anything else is just bad UX.

> Avahi is enabled by default on GNOME.

Maybe gnome should just not turn this on by default.

> So the main problem is probably information gathering or device fingerprinting.
> 
> But like with the other services, I am not sure increasing the attack surface without user’s explicit consent is a good trade-off. Especially for an unauthenticated service like this.

Anyone conscious about this can just disable avahi completely. 

---

This change also breaks pulseaudio zeroconf which relies on avahi.
