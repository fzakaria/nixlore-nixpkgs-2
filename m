From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twisted: remove dropin.cache files
Date: Tue, 24 May 2022 18:15:38 +0000
Message-ID: <174239.c1136284647@nixpkgs.nixlore.dev>
In-Reply-To: <174239@nixpkgs.nixlore.dev>
References: <174239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174239#issuecomment-1136284647
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One idea that immediately comes to mind is having a cache file per package, e.g. dropin.cache.d/twisted and dropin.cache.d/magic-wormhole-transit-relay. Each package would put its plugins in some kind of "namespace" that should usually match the package name.

This sounds like how it already works in Twisted for the dropins themselves.  For example, Twisted contributes a dropin named "twisted_web" by distributing `twisted/plugins/twisted_web.py`.  magic-wormhole-transit-relay contributes a dropin named "magic_wormhole_transit_relay" by distributing `twisted/plugins/magic_wormhole_transit_relay.py".

Only when we get to the dropin cache file is there a conflict - and the conflict is by design.  By putting the information for both "twisted_web" and "magic_wormhole_transit_relay" into "dropin.cache", the plugin system only has to read "dropin.cache" - not all of the other dropins in the directory.

If you namespaced the cache then I think the result would undo any possible gain you could receive from the cache existing in the first place.
