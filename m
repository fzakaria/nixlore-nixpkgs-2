From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 26 Feb 2021 10:38:19 +0000
Message-ID: <112477.c786564092@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-786564092
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The build step is just doing `mix compile`. (I'm thinking that there should be the ability to pass compile time flags probably. I know I almost always use the `--warnings-as-errors`
> * The install step would be doing the `mix release`. Not sure about this one. Just thinking that those two steps need to be separated in order to enable passing frontend dependencies.

I don't think there is a need to separate these two steps for the frontend, we can install the compiled frontend over the source before `mix compile` is run.

> * I'm still not sure about having the buildMix also fetch the dependencies. Perhaps this should be separated and left to the user? The user would then fetch-mix-deps and then pass that to buildMix ?

~~Yes, I also think it is best that `buildMix` does only mix-specific things~~

sorry, I misread, I think if we want to follow nixpkgs' other builders, we should wetch the dependencies by default. The only downside that I'm seeing, is that we change the meaning of `buildMix` and if anyone is using it outside of nixpkgs, this will break compatibility.

A nice compromise would be a `dontFetchMixDeps` which I would default to false.
