From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Thu, 28 Sep 2023 01:55:45 +0000
Message-ID: <255547.c1738330154@nixpkgs.nixlore.dev>
In-Reply-To: <255547@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#issuecomment-1738330154
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for linking the home-manager reference. I think the DAG option is interesting!

Both DAG and `order` face ambiguous ordering scenarios, and I think both can be made to tie-break on the rule name. In the case of `order`, I think this happens already because `sort` is a stable sort.

With `order`, we can define well-known values, for example `1000` could mean "first pass", 2000 could mean "2FA", etc. With DAG, we can do something similar by ordering rules before/after some well-defined labels (almost like systemd targets).

I don't know how the DAG option handles config overrides. Is it practical for users to reorder rules? If there is a graph `a -> b -> c`, then setting `c -> b` would create a cycle, so the user would have to somehow unset `b -> c` in order to get `a -> c -> b`. Reordering like this is simpler with `order` at first glance.

I'm not worried about exhausting the rule space with `order`. We can make the spacing 100 or 1000 and make it arbitrarily unlikely that someone will declare that many PAM rules.

> What if I create more than 1000 / 10 rules? Again, it looks like I would get two rules with the same order value.

The values don't wrap around. If there are many rules, the value will just get arbitrarily large. The `order` for a rule defined in the hardcoded list in `pam.nix` is `1000 + i * 10`, but the [default for the submodule](https://github.com/NixOS/nixpkgs/blob/57b5f1e3521e8626573eed9624b432818d345741/nixos/modules/security/pam.nix#L490) is simply `1000`.

> This might make using entries with `[value=N]` controls somewhat unreliable, but I suspect that’s the case even with numbered ordering.

Yes, I think it's a (mild) problem with both. It can be solved with `substack` rules so that `[value=N]` controls are never needed.

---

My thinking is that _for now_, it doesn't matter much which one we choose. The new options are all hidden from the manual, so we can freely change the option interface in a follow-up PR. It should be easy to find and update usages inside nixpkgs.

I lean toward sticking with `order` because (a) it's more clear how rules may be reordered, and (b) it looks like the DAG option involves pulling some code from home-manager into nixpkgs lib. I would also like to experiment with the user experience of the DAG option to make sure it supports the main use cases.

Overall, I'm aiming to make a series of PRs to overhaul `pam.nix`, so it's not important that this one gets everything perfect.

**Questions for all:**

1. Do you agree that it's okay to stick with `order` for at least this first round of changes?

2. Do you think the new options being hidden is enough to let us safely break the interface in the future?
