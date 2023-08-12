From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] Update GuPNP
Date: Sat, 12 Aug 2023 03:37:00 +0000
Message-ID: <248622.c1675658636@nixpkgs.nixlore.dev>
In-Reply-To: <248622@nixpkgs.nixlore.dev>
References: <248622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248622#issuecomment-1675658636
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to breakage of gupnp 1.4.z

Will #246931 help? Switching between libsoup 2/3 [^1] is not something I can do bravely and I am honestly more confident to review #246931 instead if the breakage is caused by meson 1.2 :bow: 

Edit: In particular, bbcd089a930dfa9f0f8797b474a400b9a5ecf4a2 should break all its downstream users in theory which I would like to avoid. And it is probably a good idea to check gupnp-igd / libnice users in run-time which (directly or transitively) pulls in libsoup 2. If you see `libsoup2 symbols detected. Using libsoup2 and libsoup3 in the same process is not supported.` then it breaks.

[^1]: See the #182618 "Main pain points" (this is why we package a separate gupnp_1_6 here I think).
