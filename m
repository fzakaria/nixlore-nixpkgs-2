From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Wed, 07 Apr 2021 20:50:41 +0000
Message-ID: <112928.c815254180@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-815254180
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So your experiment was intended to see if adding `-j1` would make gcc reproducible without the changes proposed in this PR, and it showed that `-j1` is not sufficient, and apparently there's still entropy coming from somewhere?

Yes, exactly

> (I would like to see this PR merged, continuing work on adding PGO back in a deterministic way in parallel)

100% agree. I still think we can do better, it just needs a ton of work.

I need to keep digging about PGO. I still don't get how entropy is injected.
Ideally we need to "step" in between the different compilation stages and compare the different output of compilation.

As far as I can tell, there is noise/entropy generated in the "stagetrain" but I can't what it's coming from (yet).
