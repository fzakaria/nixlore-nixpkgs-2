From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] GZDoom 4.3.3 -> 4.4.2
Date: Wed, 17 Jun 2020 21:52:42 +0000
Message-ID: <90690.c645644982@nixpkgs.nixlore.dev>
In-Reply-To: <90690@nixpkgs.nixlore.dev>
References: <90690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90690#issuecomment-645644982
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that I get the same hash mismatch which cole-h reported. Fixing that, I run into an error concerning `libraries/zmusic/mididevices/music_fluidsynth_mididevice.cpp`. Apparently since the previously packaged version, zmusic was made into its own repository on GitHub, with gzdoom depending on it. Hence we'll require a little more changes to the Nix package. (A template for how this could look like is [this package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/xmpp/ejabberd/default.nix), though I cannot vouch for whether this is considered best practice, being inexperienced myself.)

As I understand it, `git-prefetch-url` may only be used if the Nix package actually references the tarball by URL. If instead `fetchFromGitHub` is used, as it is here, you need to use `git-prefetch-git https://github.com/coelckers/gzdoom g4.4.2`. I'm sorry that you ran into this problem. I'm also just a random passer-by, but I guess that a patch to fix the documentation to be more clear on this point will be gladly appreciated, if you'd like to contribute in this fashion!
