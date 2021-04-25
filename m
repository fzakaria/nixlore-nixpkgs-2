From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Sun, 25 Apr 2021 13:37:46 +0000
Message-ID: <119452.c826326120@nixpkgs.nixlore.dev>
In-Reply-To: <119452@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#issuecomment-826326120
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy - I didn't explain it very well in the initial post but what I would like to see is that fetching deps individually becomes the standard way of building erlang packages with nix, so this shouldn't affect your usecase. If we get as far as modifying `buildRebar3` then it would be great if you could help test to make sure we haven't broken anything for you. 

@gleber Thanks for the feedback and pointing me to `rebar3_nix`. You're right that the PR is a bit unfocused - I'll refactor this PR focus on `rebar3WithPlugins` as you suggested and address handling deps in a second PR. 

Regarding handling deps, I see that `rebar3_nix` uses the same approach as `rebar-nix-bootstrapper` so that would be a nice incremental approach to getting rid of the fixed output derivation. However there is another approach I think we should consider which seems to work quite well in my (not very extensive) testing:
-  use a `rebar3` which has been unzipped and puts its own libraries at the end of `ERL_LIBS` (like `rebar3WithPlugins {}` from this PR). This is necessary to avoid `rebar3`'s own dependencies from taking precedence.
- set `{deps, []}` in `rebar.config` and delete `rebar.lock`
- provide the compiled dependencies on `ERL_LIBS`
- use rebar3 as usual (eg `rebar3 release`)

I was thinking we could patch rebar3 to ignore the `deps` clause and lock file when an env var is set, to enable this with an unmodified `rebar.{config,lock}`. It might be possible to do it in a plugin too, but AFAICT it would be a bit hacky (overriding and wrapping the builtin providers).

It's hard for me to tell what's best here -- the bootstrapper approach is appealing in that it works with unmodified `rebar3`. OTOH it seems to me like `ERL_LIBS` should be the correct way to provide compiled dependencies, and we should work to get better support for that in `rebar3` (upstream or by patching).
