From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 1.10.3 -> 1.11.1
Date: Tue, 04 Jan 2022 20:30:35 +0000
Message-ID: <153508.r843972623@nixpkgs.nixlore.dev>
In-Reply-To: <153508@nixpkgs.nixlore.dev>
References: <153508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153508#pullrequestreview-843972623
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> latest version which supports darwin/arm64 (hopefully this can be backported, although I'm new to nix and am unsure of exact policies on this)

In general we don't backport major updates, and Consul in particular is problematic, because it gives no forward compat at all, meaning that if you upgrade from 1.10 to 1.11, and something breaks, and you decide to roll back, the on-disk data was already permanently upgraded and the old version will refuse to read it.

In any case, where did you get the info about

> supports darwin/arm64

from? Maybe a newer 1.10 point release also provides that? That one we could backport to 21.11.
