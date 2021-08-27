From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Docker on AWS EC2 breaks EC2 metadata route because of DHCP
Date: Fri, 27 Aug 2021 13:27:47 +0000
Message-ID: <109389.c907202941@nixpkgs.nixlore.dev>
In-Reply-To: <109389@nixpkgs.nixlore.dev>
References: <109389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109389#issuecomment-907202941
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to +1 this as I just ran into a similar issue, but way worse on Oracle's Cloud (OCI).

For OCI it's not just the metadata service but their network setup also originates ICMP unreachable from `169.254.0.0/16` on the primary interface. Starting a single docker/podman container will result in ICMP unreachable being dropped due to the newly acquired route (even though `rp_filter` is set to 2), which is problematic if you rely on PMTU discovery to work.

In my case, network connectivity to the machine failed, but only after the ~0-10 mins required for a discovered MTU entry to be evicted from the cache. Lots of fun was had debugging that one.

Assigning IPv4LL in the first place seems like a fringe use case to me - even more so when considering `veth*` specifically. I'd argue it makes more sense to make DHCP on such interfaces opt-in.
