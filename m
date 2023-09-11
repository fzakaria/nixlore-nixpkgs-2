From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.wagtail: 5.0.2 -> 5.1.1
Date: Mon, 11 Sep 2023 08:01:21 +0000
Message-ID: <252728.c1713368531@nixpkgs.nixlore.dev>
In-Reply-To: <252728@nixpkgs.nixlore.dev>
References: <252728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252728#issuecomment-1713368531
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m a bit surprised the `wagtail` package could be built, because [it now depends on `Willow[heif]`](https://github.com/wagtail/wagtail/blob/v5.1.1/setup.py#L33), which is not yet in nixpkgs and which depends on [`pillow-heif`](https://pypi.org/project/pillow-heif/), which is also not yet in nixpkgs.

I made a quick attempt at packaging it but there’s [some cmake magic](https://github.com/bigcat88/pillow_heif/blob/master/libheif/linux_build_libs.py) that will need to be fixed, if anyone wants to give it a try.
