From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: replace extraConfig option with settings option
Date: Fri, 11 Sep 2020 11:24:24 +0000
Message-ID: <95880.c691037457@nixpkgs.nixlore.dev>
In-Reply-To: <95880@nixpkgs.nixlore.dev>
References: <95880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95880#issuecomment-691037457
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be kinder to users to have a smooth upgrade path.
> Is it possible to deprecate `extraConfig` for one release then remove it in the next release?

While I hate making changes that instantly force users to adapt without prior notice, in the case of `extraConfig` it is "worth it", at least in my opinion.

When asked about keeping both a `settings` and `extraConfig` option @Infinisil [had this to say](https://github.com/NixOS/rfcs/pull/42#issuecomment-475873999), which I think is quite relevant:
> I'd rather not if possible, because then we have problem of not being able to merge values set in `extraConfig` with all other values, there are essentially two incompatible ways of specifying configuration then.

Further to this I would argue that migrating from `extraConfig` to `settings` is very trivial so it shouldn't take more than a minute or two.

Have I sufficiently addressed your concerns? I'm happy to continue the discussion and consider this further if not.
