From: "sjaeckel" <sjaeckel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Mon, 10 May 2021 10:34:44 +0000
Message-ID: <121546.c836531690@nixpkgs.nixlore.dev>
In-Reply-To: <121546@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#issuecomment-836531690
X-GitHub-Login: sjaeckel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj asked me to comment on this PR

IMO that patch to build `libtomcrypt` (ltc) always with support of a math provider makes sense as most users of ltc also want asymmetric crypto.

IMO choosing `libtommath` (ltm) is also fine.

There's support for 3 different math providers in ltc: ltm, `tomsfastmath` (tfm) and `gnump` (gmp).
One could also enable support for all three and let the user decide which provider she installs/enables at runtime.

i.e. dependencies would then be:
```
ltc -> (opt. ltm, opt. tfm, opt. gmp)
firebird -> (ltc, ltm)
```

This is kinda OT: The dropbear package could also be built against the system ltc and ltm.
