From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Mon, 12 Dec 2022 02:44:09 +0000
Message-ID: <205399.c1345786914@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1345786914
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Querying via the avahi-daemon or any other mechanism should always work without a firewall rule, since it creates a connection tracking rule and a stateful firewall accepts incoming packets for established/related flows.

IIRC @rapenne-s said that both didn't work. That wouldn't be very surprising: If querying would involve sending a packet to a broadcast address and receiving a packet from a unicast address, there would be no matching connection tracking entry for the unicast packet.
