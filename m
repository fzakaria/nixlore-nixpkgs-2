From: "aditsachde" <aditsachde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: dns not working (reply from unexpected source)
Date: Tue, 27 Oct 2020 00:10:15 +0000
Message-ID: <98766.c716894280@nixpkgs.nixlore.dev>
In-Reply-To: <98766@nixpkgs.nixlore.dev>
References: <98766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98766#issuecomment-716894280
X-GitHub-Login: aditsachde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martijnjanssen Thank you for linking that issue. I was still having some networking issues, but they were occurring on an Ubuntu-based cluster as well so I just assumed it was because of something on my network. Adding those rules fixed it.

@euank When I get a chance sometime later, I'll test out #101744 and see if kernel modules work out of the box. I don't think we can possibly cover all firewall details, but we can probably assume that if someone is configuring the cidr or swapping out the overlay network, they are capable of configuring the firewall. I do agree that opening the firewall by default is probably a bad idea. However, an `openFirewall` option that defaults to false like many other modules have might be a decent compromise.
