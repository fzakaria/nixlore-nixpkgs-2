From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitimage: 0.18.3 -> 0.19.3 + broken packages
Date: Fri, 19 Aug 2022 20:53:09 +0000
Message-ID: <181972.c1221084488@nixpkgs.nixlore.dev>
In-Reply-To: <181972@nixpkgs.nixlore.dev>
References: <181972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181972#issuecomment-1221084488
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If any of those packages end up in a python env where the other scikitimage exists, then the build will fall apart which we usually try very hard to avoid. I am not sure if we want to proceed this route. Do we have any alternative or patches we could fetch instead?

It seems that there was a (non-trivial) backwards-incompatible API change in `scikit-image`, I'm not sure if a simple patch can be made.

* `mask-rcnn` is officially deprecated;
*  `imgaug` haven't got any commits in the last two years;
*  `batchgenerators` is _kinda_ inactive: no activity since March.
 
Despite these packages seem abandoned, I'm not sure about the users, so I prioritized keeping these packages somehow working out of the box. But you're right, there's a risk of having version clash. Should these packages be marked as broken and `scikitimage_0_18` dropped?

Also could you explain the difference between propagating and overwriting?
