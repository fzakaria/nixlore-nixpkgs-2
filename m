From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piccata 1.0.1 -> 2.0.0
Date: Thu, 11 Jun 2020 01:41:30 +0000
Message-ID: <90105.c642354653@nixpkgs.nixlore.dev>
In-Reply-To: <90105@nixpkgs.nixlore.dev>
References: <90105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90105#issuecomment-642354653
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM
> 
> failures are broken on target branch
> 
> ```
> https://github.com/NixOS/nixpkgs/pull/90105
> 2 packages failed to build:
> nrfutil python27Packages.piccata
> 
> 2 packages built:
> python37Packages.piccata python38Packages.piccata
> ```

Thanks for the review :)

Yes, as mentioned above:

 - piccata will no longer build on python2.7; but this is EOL so not considered a problem
 - nrfutil will not build ... this has been fixed and will be introduced in a later patch because it depends on this and other pull requests. See https://github.com/siriobalmelli-foss/nixpkgs/tree/upgrade/nrfutil

I did get nrfutil building, but there are quite a few patches required to get there.
Not sure if you'd prefer to see all patches in a single pull request, but right now I have every patch  broken out as a separate branch, and I've filed a PR for each of them:

- https://github.com/NixOS/nixpkgs/pull/90098
- https://github.com/NixOS/nixpkgs/pull/90100
- https://github.com/NixOS/nixpkgs/pull/90108

... and then once this PR and the above are merged, I would submit the remaining patches:

- https://github.com/siriobalmelli-foss/nixpkgs/commit/ab66f27b570725822000b3b00a7ef17edbb327f4
- https://github.com/siriobalmelli-foss/nixpkgs/commit/be59b2c053449a0ccaae6492b7ab529d7a8114ac

... all so I can finally fix nrfutil:

- https://github.com/siriobalmelli-foss/nixpkgs/commit/ca45b4290615ca146a6c76899e7d5e43686b5674

Again, pls let me know if you'd like to see all patches together or if I should follow the current plan.
Thanks.
