From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: don't start until network is online
Date: Thu, 20 Apr 2023 17:45:46 +0000
Message-ID: <227271.c1516716738@nixpkgs.nixlore.dev>
In-Reply-To: <227271@nixpkgs.nixlore.dev>
References: <227271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227271#issuecomment-1516716738
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be unnecessary, and in some cases can be harmful to tailscale working. network-online.target is kind of a legacy antipattern in systemd, it only exists because pre-systemd init systems had this idea that the network becomes "online" at some point and then is always there and never changing ever again.

But in reality, "network online-ness" is a very fuzzy concept that breaks down in all but the most trivial configurations. Even more "fun", pulling network-online.target into the bootup sequence creates a forced synchronization point that removes a lot of parallelism and greatly slows down bootup a lot in less-than-perfect environments. For example, if you boot a laptop someplace where you don't have wifi settings saved yet, network-online.target will block boot for several minutes until it gives up, and all the stuff that depends on network-online.target will not start at all until started manually.

The modern recommendation for network-enabled daemons, is to start as soon as it is safe to (after network-pre.target, because firewalls etc. order themselves before network-pre) and dynamically react to changes in the network stack, so that they notice when they need to do stuff. Tailscale does this, it monitors interface and routing table state via netlink and changes states/retries/goes quiescent depending on the network state it sees.

If you're seeing tailscale not doing that, then that's a bug that should be looked into upstream, because Tailscale should start correctly right after network-pre and adapt gracefully as the network stack comes up and changes. Papering over those issues during boot with network-online.target will just lead to even more subtle, hard to debug problems when networking state changes at runtime after boot (e.g. network interface flaps, or a new network interface is connected, or a sysadmin run a BGP daemon that causes a mass reconfiguration of the network...).
