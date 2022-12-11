From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Sun, 11 Dec 2022 16:16:25 +0000
Message-ID: <205399.c1345595310@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1345595310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would it make sense to have `services.xserver.desktopManager.gnome.openFirewall` acting on avahi?

No, not really. This would make the configuration of gnome needlessly complex and anyone trying to discover a network printer will be really confused why it is not working. 

> With IPv6, by default we may not want such services to listen to public addresses.

You're IPv6 network would need to be configured to fully expose all hosts by default. All routers I have used do not do this and either require you to allow forwards of these ports explicitly or port forwarding because of nat.
