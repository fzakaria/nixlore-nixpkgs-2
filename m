From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Sun, 11 Dec 2022 09:57:59 +0000
Message-ID: <205399.c1345508496@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1345508496
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best solution would be to only open the port on "local networks" or only allow local IP to connect, but as stated, we don't have options to know that currently, and it would certainly require more configuration than adding `services.avahi.openFirewall.enable = true;`.

With IPv6, by default we may not want such services to listen to public addresses.

The best option IMO would be to add a reference to `services.avahi.openFirewall.enable` in `services.xserver.desktopManager.gnome.enable` to tell people about it.
