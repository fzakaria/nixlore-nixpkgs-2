From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Wed, 24 Aug 2022 23:24:14 +0000
Message-ID: <183051.c1226593335@nixpkgs.nixlore.dev>
In-Reply-To: <183051@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#issuecomment-1226593335
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of nixpkgs-review pr 183051 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

I skimmed over the breakages. Many seem to be caused by the following:

- chex: broken by upstream removal of `tree_multimap`. Fixed by upgrading to latest (0.1.4)
- jmp: broken by upstream removal of `tree_multimap`. Fixed by upgrading to latest (https://github.com/deepmind/jmp/commit/260e5ba01f46b10c579a61393e6c7e546aeae93e)
- distrax: many tests fail; upgrade to latest not possible since it adds a `numpy<1.23` version bound
- tensorflow-datasets: long-running test suite; not sure if it'll be fixed by the above fixes or a version bump

The others seem to be broken by unrelated issues (mostly incompatible `scipy` and `rich` versions).
