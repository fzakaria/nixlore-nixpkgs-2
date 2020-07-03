From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages: don't recurseIntoAttrs
Date: Fri, 03 Jul 2020 20:19:49 +0000
Message-ID: <92099.c653668354@nixpkgs.nixlore.dev>
In-Reply-To: <92099@nixpkgs.nixlore.dev>
References: <92099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92099#issuecomment-653668354
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so what I was thinking is you get something like
- For Python 2.7: `python3Packages` -> `python2Packages` -> your overrides 
- For Python 3.x:  `python3Packages` -> your overrides for all python 3 packages -> your per python 3 interpreter overrides
Basically closer to Haskell.

The disables for Python 2 would then move into the python 2 overlay. Heck, we could even decide that it does not depend on the python3 packages set at all.
