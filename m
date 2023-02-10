From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pentablet: Unify packages?
Date: Fri, 10 Feb 2023 00:19:10 +0000
Message-ID: <213263.c1425009368@nixpkgs.nixlore.dev>
In-Reply-To: <213263@nixpkgs.nixlore.dev>
References: <213263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213263#issuecomment-1425009368
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick script reveals that all of the downloads have the same sha256 hash, so it seems perfectly fine to do this.

A couple of questions:

1. Although this is the driver for quite a lot of the tablets, it is not the driver for _all_ of them. Should we 
     * a) rename `xp-pen-deco-01-v2-driver` to `xp-pen-pentablet-driver` and hope people pick up on which tablets it does and does not work for, or
     * b) make a package collection `xpPenDrivers.deco-01-v2`, `xpPenDrivers.artist-pro-16`, etc., where some names are aliases to the same package?
2. What should I do about the datadir? Currently it's set to `/var/lib/xppend1v2`. Should it be renamed to something more common (I dunno, `/var/lib/xp-pentablet`)?
    * Taking option (1b) above would allow us to use different data directories between different drivers if necessary, but I believe having shared settings across different tablets might be useful, so we should probably keep the data directory the same.
