From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam/fetchMixDeps: disable --only flag when mixEnv is empty
Date: Fri, 17 Feb 2023 14:38:04 +0000
Message-ID: <216214.c1434737238@nixpkgs.nixlore.dev>
In-Reply-To: <216214@nixpkgs.nixlore.dev>
References: <216214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216214#issuecomment-1434737238
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Hi.

I'm sorry to inform you there is an issue in this patch I proposed.

As it is, when `fetchMixDeps` is executed without `mixEnv` argument. In installPhase, env vars are as:
> MIX_ENV => prod
> mixEnv =>

Which causes default behavior to include all dependencies and not just `prod`.

It seems: optional attrs values are not included in `@attrs` variable.

Was able to reproduce issue in repl:
> ({ a, b ? 2 }@z: z) { a=1; }
> \# { a = 1; }

A possible solution would be to use variable `MIX_ENV` instead of `mixEnv`.

Will propose a PR fixing this (so empty is `prod` and not `all`).
