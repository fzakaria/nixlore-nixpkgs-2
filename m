From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Mon, 04 Sep 2023 16:02:01 +0000
Message-ID: <242098.c1705488154@nixpkgs.nixlore.dev>
In-Reply-To: <242098@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#issuecomment-1705488154
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> weird, because it makes it so that there are now two variables for setting the nix path:
> 
> nix.settings.nix-path and nix.nixPath

I have only preserved `nix.nixPath`, which was already somewhat redundant. It sets the environment instead of `/etc/nix/nix.conf`.
iirc I did have to affect both in order to achieve a Nix that doesn't have rudimentary channel behavior.

Main thing is that I wasn't aware of Nix's strange treatment of `nix-path` vs `NIX_PATH`.

My original intent with this PR had two layers
- Make it possible to not have any channels, without Nix complaining about it. I didn't have any channels on a fresh install and it was bothering me.
- Help find possible spurious usages of channels and/or the default `NIX_PATH`, for both flakes and - perhaps - pure mode without flakes.

It was not my intent to break `NIX_PATH` entirely. If you have, say, a nix shell which sets it to what the repo has pinned, that should just work.
