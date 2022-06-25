From: "majestrate" <majestrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Sat, 25 Jun 2022 20:54:42 +0000
Message-ID: <175335.c1166359917@nixpkgs.nixlore.dev>
In-Reply-To: <175335@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#issuecomment-1166359917
X-GitHub-Login: majestrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > on the route poker issue, have you tried adding an
> > `ExecStartPre=/usr/bin/nm-online -s -q`
> > to lokinet.service? if that alleviates the issue i may know the underlying cause.
> 
> The machine I tested it on doesn't use NetworkManager (it's a server)
> 
> But if you want I can test whether this fixes the issue on my desktop machine.
> 
> EDIT: it seems to be very random because, I just tried rebooting my server and `curl api.ipify.org`, got no response at all. Then rebooted again, and now it showed my real ip.

the route poker will do nothing on a box with a network interface with a public ipv4 address right now. it is meant for machines with NAT, if you run it on a setup like a server it is highly suggested to run it in an lxc that uses a private range for ease of management.
