From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 00:57:18 +0000
Message-ID: <122374.c837575598@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-837575598
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did a cursory test.
For every dependency, even if there are no beamdeps, we are doing symlinks to elixir and the like
```
Target is _build/prod/lib/Making symlink from /nix/store/rljrkqdf9gkqbw5njqm2663krvs4c3z7-elixir-1.11.4/lib/elixir/lib/logger to _build/prod/lib/logger
Making symlink from /nix/store/rljrkqdf9gkqbw5njqm2663krvs4c3z7-elixir-1.11.4/lib/elixir/lib/elixir to _build/prod/lib/elixir
Making symlink from /nix/store/rljrkqdf9gkqbw5njqm2663krvs4c3z7-elixir-1.11.4/lib/elixir/lib/ex_unit to _build/prod/lib/ex_unit
Making symlink from /nix/store/rljrkqdf9gkqbw5njqm2663krvs4c3z7-elixir-1.11.4/lib/elixir/lib/mix to _build/prod/lib/mix
Making symlink from /nix/store/rljrkqdf9gkqbw5njqm2663krvs4c3z7-elixir-1.11.4/lib/elixir/lib/eex to _build/prod/lib/eex
Making symlink from /nix/store/rljrkqdf9gkqbw5njqm2663krvs4c3z7-elixir-1.11.4/lib/elixir/lib/iex to _build/prod/lib/iex
Making symlink from /nix/store/dbc8nx0p6prvfx9gvgghqs3zwpxmzf8m-hex-0.21.2/lib/erlang/lib/hex to _build/prod/lib/hex
```
I don't think that is what we want.
