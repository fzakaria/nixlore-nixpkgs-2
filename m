From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: declarative creation of buckets/groups/policies/users (#89559)
Date: Fri, 02 Dec 2022 00:07:13 +0000
Message-ID: <164235.c1334600694@nixpkgs.nixlore.dev>
In-Reply-To: <164235@nixpkgs.nixlore.dev>
References: <164235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164235#issuecomment-1334600694
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Terraform providers ... might do a better job at thi

Terraform, by design, manages state. NixOS, by design, does not. "might" was the wrong choice of wording.

> as we already have `ensure*` options for PostgreSQL and all.

Which I authored and deeply regret. There are a ton of problems with the `ensure*` options in the `postgres` module.

> The only reason for why I would say this PR would be a bad idea is, if it rots and never get maintained, breaking things at some point.

I'll continue my point above about the `ensure*` options in the `postgres` module: Other modules start using `ensure*` options and become dependant on them. Module authors may not realize the implications. We had a case some time back where another module ended up breaking user setups because it depended on `ensure*` options which weren't reproducible. And of course we do the damage of promoting a bad solution that most people don't end up understanding and never realize it is a problem.

I'll summarize my position by quoting myself from above:
> This leads to configuration files which don't match the actual configuration of a machine, doesn't it? NixOS machines which are difficult to reason about aren't very good NixOS machines...

That being said... we're both members of the community and respect each other's decisions and positions. I have stated my case and would be happy to discuss further if you think there would be value in that. If not I will at least feel satisfied that I made the argument against when someone hits the merge button. Thanks for hearing me out ❤️
