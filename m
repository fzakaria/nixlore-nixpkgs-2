From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] elixir_1_15: init at 1.15.0
Date: Fri, 23 Jun 2023 07:08:09 +0000
Message-ID: <239256.c1603780112@nixpkgs.nixlore.dev>
In-Reply-To: <239256@nixpkgs.nixlore.dev>
References: <239256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239256#issuecomment-1603780112
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada: in response to your [request](https://github.com/NixOS/nixpkgs/pull/238583#issuecomment-1603142165):

So I have used this branch in one of my Elixir project and it works.

However, I had to add `{:ssl_verify_fun, ">= 0.0.0", manager: :rebar3, override: true}` in my `mix.exs` (see https://github.com/edgurgel/httpoison/issues/46#issuecomment-1599870487).

Also, the output of `mix dialyzer` contains some errors (`Error loading table, dependency list may be incomplete.` and `Unknown application ...` ) even though it runs successfully:

```
mix dialyzer
===> Analyzing applications...
===> Compiling ssl_verify_fun
Generated myapp app
Finding suitable PLTs
Checking PLT...
Error loading table, dependency list may be incomplete.
 {~c"no such file or directory", ~c"table.app"}
Error loading myxql, dependency list may be incomplete.
 {~c"no such file or directory", ~c"myxql.app"}
Error loading tds, dependency list may be incomplete.
 {~c"no such file or directory", ~c"tds.app"}
Error loading table, dependency list may be incomplete.
 {~c"no such file or directory", ~c"table.app"}
Error loading poolboy, dependency list may be incomplete.
 {~c"no such file or directory", ~c"poolboy.app"}
Error loading table, dependency list may be incomplete.
 {~c"no such file or directory", ~c"table.app"}
Error loading myxql, dependency list may be incomplete.
 {~c"no such file or directory", ~c"myxql.app"}
Error loading tds, dependency list may be incomplete.
 {~c"no such file or directory", ~c"tds.app"}
Error loading bandit, dependency list may be incomplete.
 {~c"no such file or directory", ~c"bandit.app"}
Error loading bandit, dependency list may be incomplete.
 {~c"no such file or directory", ~c"bandit.app"}
Error loading table, dependency list may be incomplete.
 {~c"no such file or directory", ~c"table.app"}
[:absinthe, :absinthe_plug, :absinthe_relay, :argon2_elixir, :asn1, :backoff, :bandit, :bodyguard, :castore, :comeonin, :commanded, :commanded_ecto_projections, :commanded_eventstore_adapter, :compiler, :cowboy, :cowboy_telemetry, :cowlib, :crypto, :dataloader, :db_connection, :decimal, :ecto, :ecto_sql, :eex, :elixir, :elixir_uuid, :enough, :eventstore, :expo, :file_system, :fsm, :gen_stage, :gettext, :inets, :jason, :kernel, :libgraph, :logger, :mime, :myxql, :nimble_parsec, :phoenix, :phoenix_ecto, :phoenix_html, :phoenix_live_reload, :phoenix_pubsub, :phoenix_template, :phoenix_view, :plug, :plug_cowboy, ...]
Looking up modules in dialyxir_erlang-25.3.2_elixir-1.15.0_deps-dev.plt
Looking up modules in dialyxir_erlang-25.3.2_elixir-1.15.0.plt
Looking up modules in dialyxir_erlang-25.3.2.plt
Finding applications for dialyxir_erlang-25.3.2.plt
Finding modules for dialyxir_erlang-25.3.2.plt
Adding 203 modules to dialyxir_erlang-25.3.2.plt
done in 0m36.21s
Finding applications for dialyxir_erlang-25.3.2_elixir-1.15.0.plt
Finding modules for dialyxir_erlang-25.3.2_elixir-1.15.0.plt
Copying dialyxir_erlang-25.3.2.plt to dialyxir_erlang-25.3.2_elixir-1.15.0.plt
Looking up modules in dialyxir_erlang-25.3.2_elixir-1.15.0.plt
Checking 203 modules in dialyxir_erlang-25.3.2_elixir-1.15.0.plt
Adding 255 modules to dialyxir_erlang-25.3.2_elixir-1.15.0.plt
done in 0m26.19s
Finding applications for dialyxir_erlang-25.3.2_elixir-1.15.0_deps-dev.plt
Unknown application :bandit
Unknown application :myxql
Unknown application :poolboy
Unknown application :table
Unknown application :tds
Finding modules for dialyxir_erlang-25.3.2_elixir-1.15.0_deps-dev.plt
Copying dialyxir_erlang-25.3.2_elixir-1.15.0.plt to dialyxir_erlang-25.3.2_elixir-1.15.0_deps-dev.plt
Looking up modules in dialyxir_erlang-25.3.2_elixir-1.15.0_deps-dev.plt
Checking 458 modules in dialyxir_erlang-25.3.2_elixir-1.15.0_deps-dev.plt
Adding 1442 modules to dialyxir_erlang-25.3.2_elixir-1.15.0_deps-dev.plt
done in 2m22.98s
No :ignore_warnings opt specified in mix.exs. Using default: .dialyzer_ignore.exs.

Starting Dialyzer
[
  check_plt: false,
  init_plt: ~c"/home/me/dev/myapp/_build/dev/dialyxir_erlang-25.3.2_elixir-1.15.0_deps-dev.plt",
  files: [
  [TEXT REDACTED]
   ...],
  warnings: [:unknown]
]
Total errors: 1, Skipped: 1, Unnecessary Skips: 0
done in 0m12.43s
done (passed successfully)
```
