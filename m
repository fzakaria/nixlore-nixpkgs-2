From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Sun, 11 Dec 2022 01:22:48 +0000
Message-ID: <205399.c1345427323@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1345427323
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't enough for gnome to have avahi running even if it's not allowed to dbe reachable over network?

I assume avahi will appear to be working (services will be able to register their availability) so any warnings about avahi not available will be silenced but other computers will not have access to the registry.

> Is it enabled silently by `services.xserver.desktopManager.enable`? if so, that's indeed a problem for people because they can't know what they have to do...

Looks like it’s just GNOME but the same concern still applies.

https://github.com/NixOS/nixpkgs/blob/dc46a8eb97fe3f3a4b83589c044636dfa4a62b97/nixos/modules/services/x11/desktop-managers/gnome.nix#L413
