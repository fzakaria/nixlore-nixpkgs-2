From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Mon, 12 Dec 2022 00:48:27 +0000
Message-ID: <205399.c1345719245@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1345719245
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are two things to consider for avahi running on a non-router system.

- Not allowing incoming packets on udp/5353 will prevent other machines on the network from discovering services on that machine
- Querying via the avahi-daemon or any other mechanism should always work without a firewall rule, since it creates a connection tracking rule and a stateful firewall accepts incoming packets for established/related flows.

I also think the general rule of only allowing OpenSSH daemon to open the firewall is a bit coarse. There are services (e.g. snapserver) that are simply broken without a firewall, and I'm not sure disabling `openFirewall` on those was beneficial to anyone.

Generally `openFirewall` also only works when used with `networking.firewall.enable`, so people that manage their firewalling using any other framework (e.g. nftables, ferm, shorewall) are out of scope here. 

The two question that remain are:
- What is the likely user expectation when avahi gets enabled?
- Can we take a step back from our current approach to `openFirewall`?

I don't actually think avahi is a big security threat.
