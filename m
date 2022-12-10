From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Sat, 10 Dec 2022 16:31:14 +0000
Message-ID: <205399.c1345300665@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1345300665
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avahi is enabled by default on GNOME.

From what I was able to find, opening the port itself should be safe (modulo vulnerabilities):

- https://kb.iweb.com/hc/en-us/articles/360005117952-Guide-to-Multicast-DNS-mDNS-security-issues

So the main problem is probably information gathering or device fingerprinting.

But like with the other services, I am not sure increasing the attack surface without user’s explicit consent is a good trade-off. Especially for an unauthenticated service like this.

Maybe if the firewall settings only opened the port for trusted networks (IIRC this something Windows Firewall supports)… But that would probably require firewall integrating with NetworkManager and a boolean `openFirewall` option would not be enough.
