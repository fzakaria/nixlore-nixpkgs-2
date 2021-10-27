From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Wed, 27 Oct 2021 12:59:09 +0000
Message-ID: <100057.c952901351@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-952901351
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Grafik-Plattform: Wayland
> Well I would also consider that a regression. Why does it loose settings.... aargh

> Should've read release notes...

Can someone clarify: was the intention here to make Wayland the default for users who were not ever specifying `services.xserver.displayManager.defaultSession`?  There are two cases:

a) you've got `defaultSession = plasma5`.  The release note is clear about this case: you must change it to `plasma` or `plasmawayland` (thus making an explicit decision whether to adopt Wayland now).

b) you've got no value for `defaultSession` in your config.  The release note is vague: if I don't set a value, will i end up with X11 or Wayland?

I'm in case (b), saw the release note, looked at some of the remaining issues (incl. the missing clock issue), and didn't see anything in this issue or elsewhere explicitly saying the default was changing to Wayland.  So I assumed that if I left `defaultSession` unspecified in my config, I'd remain on X11.

Now I've got a missing clock.  :-/  Took me a while to circle back to even look at whether I was on X11 or Wayland, but sure enough, I'm on Wayland without intending to be.  (In many ways that's a positive -- the switch was *almost* seamless, and if it hadn't been for the missing clock I probably never would've noticed!)
