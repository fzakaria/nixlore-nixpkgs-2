From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall blocks ICMP requests by default
Date: Wed, 19 Aug 2020 13:31:23 +0000
Message-ID: <95795.c676362486@nixpkgs.nixlore.dev>
In-Reply-To: <95795@nixpkgs.nixlore.dev>
References: <95795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95795#issuecomment-676362486
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our firewall shouldn't block any ICMP responses due to the following rule:
```
-A nixos-fw -m conntrack --ctstate RELATED,ESTABLISHED -j nixos-fw-accept
```

That's e.g. why the following works:
```console
$ michael@jarvis> ping -c1 -t4 google.de
PING google.de (216.58.212.163) 56(84) bytes of data.
From de-fra01b-rc1-ae-53-137.aorta.net (84.116.191.173) icmp_seq=1 Time to live exceeded
```

I didn't have a good test setup for PMTUD at hand but it should work the same way.

Could you check if there's maybe something else going wrong? Or verify that the problem is indeed that the firewall drops the packets (e.g. if it only works once you add a rule to accept ICMP packets)?

If it's indeed due to the firewall then it's probably due to the VPN tunneling (or the VPN provider). In theory our setup only works if the ICMP response can be matched to an existing connection (which is IIRC done by looking at the ICMP data which "includes a copy of the entire IPv4 header, plus at least the first eight bytes of data from the IPv4 packet that caused the error message").
