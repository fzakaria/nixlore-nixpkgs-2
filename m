From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.bitbucket: reintroduce
Date: Sat, 12 Feb 2022 00:29:12 +0000
Message-ID: <159374.c1036842763@nixpkgs.nixlore.dev>
In-Reply-To: <159374@nixpkgs.nixlore.dev>
References: <159374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159374#issuecomment-1036842763
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can explain why you picked the `DrFaust92` provider please?
> 
> There are 15 `bitbucket` providers on the registry: https://registry.terraform.io/search/providers?q=bitbucket, looks like there are a couple of others that are more popular and have been updated in the last few months.

So, to start with forks of the original archived hashicorp provider...
- `aeirola` was the initial popular fork, but it's been deprecated/archived and `DrFaust92`'s appears to be an active continuation of its efforts to maintain the original provider
- `Runelab` is a copy of `aeirola` with unspecified changes (no commit history) and no maintenance efforts
- `a0s` also a copy of `aeirola`
- `dj-wasabi` is also a copy of `aeirola`
- `andsafe-AG` is also a copy of `aeirola`
- `Zensor-BE` is also a copy of `aeirola` with various changes released as a beta
- ` rogercastaneda ` is also a copy of `aeirola`...
- `cibiltechgroup` is a minor fork of the original hashicorp repo
- `vahubertcibiltech` is a copy of `cibiltechgroup` by a member of that org, kinda weird
- `a0s/bitbucket-drfaust92` is a fork containing changes currently pending PR merge upstream to `DrFaust92`

Basically, 90% of them are forks people made to submit a PR to `aeirola` and only published once, probably because they were impatient while waiting for PRs to merge. The only real contender was `aeirola` (now deprecated in favour of `DrFaust92`). Its popularity could be justified by the fact that 13/15 of the options are forks of either it or its predecessor, and it includes all of their changes!

Now that leaves the real alternatives, which both appear to be full rewrites:
- https://github.com/cgroschupp/terraform-provider-bitbucket
- https://github.com/zahiar/terraform-provider-bitbucket

The former was active for 2 months last year and abandoned since July, so I'm discounting it. The latter is probably worth considering! It is however an entirely new provider, so I decided to go with a fork of the hashicorp provider for compatibility/familiarity/stability/etc reasons.
Feel free to give your opinion on `zahiar/bitbucket` as an alternative.
