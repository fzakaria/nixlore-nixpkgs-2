From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Mon, 10 May 2021 16:43:47 +0000
Message-ID: <121555.c836946206@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-836946206
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I wrote about the gist of the fix there, but here is a brief description.
> The rebar3-bootstrap script will symlink the dependencies to `_build/default/lib`. However even if the dependencies are there and compiled, it will still try to compile it's dependencies. It seems that the `_checkouts` directory should be used instead to symlink dependencies
> https://rebar3.readme.io/docs/dependencies#checkout-dependencies
> @dlesl sorry to bring you into this, but perhaps you have an opinion on this? If you don't have time or don't have an opinion, no worries at all. since the failure happens with `buildRebar3` I thought you might have relevant knowledge.
> 

I'm not sure I have all the context here but I think rebar3 will also try to compile dependencies in `_checkouts` even if they're already compiled. One solution could be to use [`rebar3 bare compile`](https://github.com/erlang/rebar3/blob/master/src/rebar_prv_bare_compile.erl), with the `paths` argument, which IIRC was added to solve this problem for `mix`. We might be able to use this in `buildRebar3` instead of the bootstrap script.
