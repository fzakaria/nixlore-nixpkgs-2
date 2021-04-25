From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Sun, 25 Apr 2021 11:58:09 +0000
Message-ID: <119452.c826312176@nixpkgs.nixlore.dev>
In-Reply-To: <119452@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#issuecomment-826312176
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dlesl I like this new approach!

I was thinking about doing something similar as the second attempt to get Erlang ecosystem in good shape in nixpkgs. Unfortunately my life path went away from Erlang world, so I do not have much motivation to work on it.

Overall, I think this is the right direction! I find it hard to review this PR as it does a lot of things at the same time.

I suggest the following steps:
- integrate rebar3nix.erl into https://github.com/erlang-nix/rebar3_nix [1]
- create a separate PR to introduce rebar3_nix plugin into nixpkgs (nixpkgs's standard "init: foo" PR)
- [not blocking, can be done in parallel] create a PR which replaces `rebar-nix-bootstraper` script with a call into `rebar3 nix bootstrap`
- split this PR into commits, which do:
  - cleans up existing `rebar3/default.nix` file by moving deps into separate file (as is) and using to iterate over `lib.mapAttrsToList`
  - introduces `rebar3WithPlugins` derivation and function (include docs updates)
  - make use of `rebar3WithPlugins` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/beam-modules/build-rebar3.nix as there's some duplication of plugin management logic there with the logic of `rebar3WithPlugins`
  - introduce `updateScript` to rebar3
- create a separate PR to init `erlang-ls` using `rebar3WithPlugins`

[1] As of current state of `rebar3_nix`, please do whatever you think is appropriate there. It needs love.
