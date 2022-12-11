From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Sun, 11 Dec 2022 22:48:14 +0000
Message-ID: <205399.c1345678637@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1345678637
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's important to know what's the difference in functionality between "the firewall rule not added" (which reportedly prevents avahi from both announcing local services to the network and v.v.) and "avahi not running". If that difference is empty, I would suggest making the default be "add the fw rule", and trying to figure out under what conditions should avahi be started at all.

I'm assuming that the benefits from being able to add an interface-dependent or wireless-network-dependent (which TTBOMK is not a thing right now) firewall rule are outweighted by the complexity, both of implementation and user-exposed.

I think it would also be useful to figure out whether the concern of possible bugs in avahi is much more important than the concern of allowing people on the local network to use functionality that avahi actually is intended to allow them to use, vice versa, or if both concerns are of a similar order of magnitude of importance.
