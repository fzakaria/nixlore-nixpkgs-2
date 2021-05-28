From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwm: restored config patch interface
Date: Fri, 28 May 2021 19:42:48 +0000
Message-ID: <124776.c850634298@nixpkgs.nixlore.dev>
In-Reply-To: <124776@nixpkgs.nixlore.dev>
References: <124776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124776#issuecomment-850634298
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And that feature would not be useful to people wanting to use dwm on a non nixos system. I used to use debian with nix, with dwm from nixpkgs.


This was just a potential nixos config option available in addition

Another reason I recommended the use of the ubiquitous overrides and overlays
It works with any nix setup and is a very useful thing to be aware of when dealing with any nix.
Getting users used to it as a pattern for enabling, disabling, and later even fixing things for themselves is important.

> In general I feel like this happened because of confusion around the "nixpkgs config set" and how it should be used. Is there good documentation on this somewhere?

In this specific case there wasn't really any confusion, it was brought up as a breaking issue in that thread.

I had a really quick look for some docs but I couldn't find anything.
Using the nixpkgs config set is highly uncommon and the strongest use is for cross program shared settings e.g. pulseaudio support and I believe some cuda stuff with the tensorflow related programs.

The go-to configuration is with overrides and overlays because it's a common nix interface and doesn't require extra argument passthrough in all-packages.nix

polybar has its arguments to enable features just like dwm has an argument for patches.
By default polybar has i3 support disabled but many users will override the package to turn it on (or just use polybarFull 🤷), no nixpkgs config set passthrough required

If you'd like to add some docs I'm sure it'd be welcomed but IDK if it's something that should be recommended people utilize from here-on (again unless its some kind of shared config across programs)
