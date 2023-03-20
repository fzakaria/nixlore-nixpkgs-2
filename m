From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixpkgs.python39Packages.cartopy
Date: Mon, 20 Mar 2023 10:21:30 +0000
Message-ID: <220607.c1475967650@nixpkgs.nixlore.dev>
In-Reply-To: <220607@nixpkgs.nixlore.dev>
References: <220607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220607#issuecomment-1475967650
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rodrum yes, looks like cartopy is broke again on master

while I am bisecting to find why it failed, to hopefully come up with a fix 

- python 3.9 is no longer built in hydra so there will be no pre compiled binaries coming cache.nixos.org, if you can, switch to 3.10 and 3.11
- while nixos/nix docker image works fine in most cases, I tend not to use it due to: disabled sandox and difficulty of setting up local caching
- building docker images locally outside of docker using nix seems to work much better, although has own disadvantages

What specifically are you trying to do ? since we know a very recent good commit hash for nixpkgs that has working cartopy we can build a docker image using nix.
