From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Write meta attribute as JSON into the derivation
Date: Wed, 20 Sep 2023 14:06:03 +0000
Message-ID: <256296.c1727805868@nixpkgs.nixlore.dev>
In-Reply-To: <256296@nixpkgs.nixlore.dev>
References: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296#issuecomment-1727805868
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure creating another type of derivation is the right approach here

I'm not creating another type of derivation. I'm suggesting simply a wrapper primop that adds a new field to the Nix db.

>  given that this is a solved problem already as experimental feature in Nix for ~2 years.

Do CA derivations work? Are they ready to be enabled by default? Are they stable? If so, then they should be unexperimental. If not, they cannot be relied upon. Even if they were non-experimental, they would not be a proper solution here: *nothing* should rebuild if you change metadata.

> 
> Note that your suggestion breaks most likely the semantics of `.drv` files if I understand it correctly, for example for existing parsers.

No, no data is stored in the drv. Just in the db associated with the drv path.
