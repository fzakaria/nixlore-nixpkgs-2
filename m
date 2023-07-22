From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Expand list of supported platforms
Date: Sat, 22 Jul 2023 20:43:19 +0000
Message-ID: <143732.c1646668197@nixpkgs.nixlore.dev>
In-Reply-To: <143732@nixpkgs.nixlore.dev>
References: <143732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143732#issuecomment-1646668197
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just pushed an update to this PR that attempts to address concerns raised.

Rather than a list of system doubles, which are inadequate as identifiers for the support tiers, it now uses the system attrsets from `lib.systems.examples`.

This is much closer to the ideal situation but there are still some problems:

1. Neither compiler nor linker are actually specified in these sets.
2. Some platform sets are probably too specific, `raspberryPi` is used to represent "armv6*-linux", which was specified as a tier 3 platform in NixOS/rfcs#46.
3. Some tiers include platforms that are and are not built by Hydra. Since it's important not to change that list willy-nilly I opted to explicitly allow only the intended systems. This is very verbose.

Item 2 could be addressed with some refactoring of `lib.systems.examples`, adding a `armv6l-linux` and then overriding that for `raspberryPi` for example.

Item 3 does have the benefit that it's clear where a certain tier isn't completely respected. All tier 3 systems should probably be built by Hydra but that's currently not the case for `x86_64-unknown-linux-musl`.

Pinging @asymmetric @RaitoBezarius, who prompted me picking this back up and might be interested.
