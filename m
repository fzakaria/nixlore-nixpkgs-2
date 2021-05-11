From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Tue, 11 May 2021 20:52:11 +0000
Message-ID: <122633.c839157280@nixpkgs.nixlore.dev>
In-Reply-To: <122633@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#issuecomment-839157280
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened this PR to get feedback on this idea which I think could simplify `buildRebar3` a bit. It uses the [`rebar3 bare compile`](https://github.com/erlang/rebar3/blob/master/src/rebar_prv_bare_compile.erl) command which as I understand it was added for use by `mix` to achieve a similar aim (compilation without any deps fetching).

@petabyteboy you mentioned that you were using `buildRebar3`, would you be interested in testing this?

I removed the `compilePorts` option because I wasn't sure what it's used for; shouldn't rebar3 packages that include native code also include the machinery to build it, for example by using `pc` via hooks? There aren't any packages in `nixpkgs` using it. @gleber you might have some more context here, and maybe some feedback on the approach generally?
