From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vvvvvv: init at 2.3.6
Date: Fri, 01 Jul 2022 16:28:26 +0000
Message-ID: <176140.c1172514659@nixpkgs.nixlore.dev>
In-Reply-To: <176140@nixpkgs.nixlore.dev>
References: <176140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176140#issuecomment-1172514659
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave a quick look.
cache.nixos.org doesn't cache unfree-redistributable packages... yet. #83884
You are right, even with the Make And Play version, data.zip is still there (even in [the official download page](https://thelettervsixtim.es/makeandplay/)), so... yeah, it should absolutely not be cached.
It would be possible to prevent it by either making data.zip itself a derivation (so that it could have `meta.license = unfree`), or by simply adding `meta.hydraPlatforms = []` so that both versions will never ever be cached no matter what happens (I prefer the second option).
At this point, though, I think it doesn't make sense to have the Make And Play version top-level...

TL;DR, if no one says anything, I'm gonna add `meta.hydraPlatforms = []` and remove `vvvvvv-makeandplay` from top-level (I'll still leave it as an option).

EDIT: Is the Make And Play version even `unfree-redistributable`? I think I'm being wrong on that part...
EDIT2: [Yes, it is](https://github.com/TerryCavanagh/VVVVVV/blob/master/License%20exceptions.md).
