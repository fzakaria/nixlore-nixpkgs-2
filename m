From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: add xdg-utils build dependency
Date: Sun, 11 Dec 2022 00:15:33 +0000
Message-ID: <205543.c1345415451@nixpkgs.nixlore.dev>
In-Reply-To: <205543@nixpkgs.nixlore.dev>
References: <205543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205543#issuecomment-1345415451
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation and sorry for my ignorance, I've never had to use openconnect with a VPN that requires browser authentication. From what you've explained, the way I see it is that this PR won't introduce any further problems with browser authentication that aren't already present, so I think it can be merged in principle.

I don't have access to a VPN that requires browser authentication though, so I'm not able to test it properly. If you have access to one, I'd propose testing it by removing `networkmanager-openconnect` from `networking.networkmanager.plugins` in `nixos/modules/services/networking/networkmanager.nix` on the master/nixos-unstable branch, and adding the `xdg-open`-enabled version from the PR branch in with the same configuration option. This way, you should be able avoid rebuilding the entirety of GNOME/KDE.
