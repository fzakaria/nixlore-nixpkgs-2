From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03: `nixos-rebuild --upgrade`failing due to fontforge-20200314 build failure
Date: Fri, 02 Oct 2020 21:51:25 +0000
Message-ID: <98475.c702973236@nixpkgs.nixlore.dev>
In-Reply-To: <98475@nixpkgs.nixlore.dev>
References: <98475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98475#issuecomment-702973236
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how useful these steps will be given that it could be dependent on some state that I'm not sure how to convey

Good thing about Nix is that build errors should be independent of your systems *state*. But unfortunately they are dependent on your systems *configuration*.

The question is how your configuration evaluates to a broken fontforge. I tested both `21d8e70a69f704a6ab971b2d8265d40cc7bb69b1` (the Nixpkgs revision your channel pointed at when you opened the bug) and `b4db68ff563895eea6aab4ff24fa04ef403dfe14` (the latest revision of `nixos-20.03`) against `nixpkgs.fontforge`, `nixpkgs.fontforge-gtk` and `nixpkgs.fontforge-fonttools` (the three Nixpkgs attributes that are most likely meant by fontforge).

So as I see it the problem could be in lots of places. Lets start with your config:

Do you have anything in `nixpkgs.overlays` in your system configuration?

Also it could be interesting to find out what exactly depends on fontforge. For that you could run `nix-store -q --tree /run/current-system`, search for fontforge and identify any parents of it in that tree. Fontforge will very likely show up in that tree multiple times, as it is a reverse dependency for lots of packages. Some fonts are built with it, and fonts are everywhere…
