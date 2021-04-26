From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Mon, 26 Apr 2021 10:25:40 +0000
Message-ID: <119452.c826716046@nixpkgs.nixlore.dev>
In-Reply-To: <119452@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#issuecomment-826716046
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dlesl I think the best near-term future is for both approaches to coexist in the `rebar3_nix` for now, until we incrementally move the whole ecosystem to the target model. I feel like `.erl` files should not be stored in nixpkgs repo as we do nowadays. I am a big fan of incremental changes.

The bootstrapper approach was used mainly due to an ability to use unmodified `rebar3`, but it is not the best solution. IIUC our goal is to introduce "ignore dependencies from config and use given deps" and "do not download anything" switches into rebar3 binary. Based on my intuition (no experiments done), the best solutions are (in order):
1. Incorporate these switches as flags/options into upstream rebar3.
2. Make use of plugins system to achieve it.
3. Make use of patches to achieve it.
4. Make use of binary repackaging to achieve it.
5. Make use of setting up the environment to trick rebar3 to do what we want it to do.

Some upstream related issues:
https://github.com/erlang/rebar3/issues/958
https://github.com/erlang/rebar3/issues/1281
