From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Fri, 24 Mar 2023 11:35:39 +0000
Message-ID: <222376.c1482662515@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1482662515
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add some historical context; Terraform introduced the registry around 0.11. We supported the old system and the registry for a while, leading to complicated code. Once 1.0 came out, zowoq helped a lot to clean things and remove the old packages that didn't migrate to the registry. That's when we agreed not to include packages outside the registry. And generally, to avoid packages with overrides and they create more maintenance burden. zowoq also set up GitHub Actions to automate the updates, helped a lot on the nixpkgs-terraform-providers-bin repo and also takes really good care of that part of nixpkgs.

@zowoq to me, the policy made sense in that context. I don't mind re-evaluating it, as long as the new policy is sustainable. At the same time, I also respect that you shouldn't be forced to maintain more code than you are comfortable with (this reminds me of the GHA discussions we were having as well). Ideally, we find a solution that satisfies you both.

Regarding the design, we hit a local maxima, but I think there is still room to improve things.

One would be to split the fat providers.json into one JSON per provider + a builtins.readDir to load them all. This makes it easier to work with individual providers, and also reduces the risk of merge conflicts. It also makes it easier to see all the available providers by navigating in nixpkgs.

Another one would be if we can use the ryantm updaters bot. See how each provider can expose an updateScript, so we don't have to maintain our own github actions script.

I think these two changes would make it easier to split the maintenance further down as well. What do you think? Making room for new contributors is also important.
