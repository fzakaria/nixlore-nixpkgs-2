From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: Fix typo in BridgeVLAN options
Date: Fri, 30 Jun 2023 21:28:20 +0000
Message-ID: <232454.r1507913751@nixpkgs.nixlore.dev>
In-Reply-To: <232454@nixpkgs.nixlore.dev>
References: <232454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232454#pullrequestreview-1507913751
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Why are the list elements wrapped in an extra single-field attrset?

When I added these options (sorry about the typo), I did it like this to keep consistency with all the other sections that can occur more than once. The routes, addresses, wireguardPeers, ipv6Prefixes, ... options all take lists of such nested attribute sets. 

I'm not aware of any technical reason for this pattern, but imho it should only be changed for *all such options* (and compatibility with the previous behaviour should be kept, at least for now), as having the behaviour for bridgeVLANs differ from all the other options would be even more confusing in my opinion.

This fix is correct and neccessary. Sorry for the delay!

Reviewed-by: apfelkuchen6 <apfelkuchen6@users.noreply.github.com>
