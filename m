From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 12 Mar 2021 16:21:33 +0000
Message-ID: <112477.c797597534@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-797597534
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like where you are going with runtime.exs. However I personally use it with environment variables. I'm not sure why mobilizon is not using it like that, but I think it would be more common to have env vars in there (not sure though). I don't know if many packages will actually require to build a runtime.exs. I would like some more opinions on that. (it doesn't change the fact that your elixir format thing is great and nixpkgs should have it!)

Thank you ^^

The reason that I'm not going with environment variables for Mobilizon, is that it uses [`Application.get_env`](https://hexdocs.pm/elixir/Application.html#get_env/3) to get its configuration, and to get it to work with environment variables, either:

The library needs to specify an environment variable as fallback with something like this:

```elixir
Application.get_env(:app, :root_key)
|> Keyword.get(:key, System.get_env("ENV_FALLBACK", "final fallback"))
```

but not every library does this for every configuration option.

Or, we can specify in the configuration (e.g. `config/runtime.exs`) that we want to configure each key with an environment variable like this:

```elixir
config :app, :root_key,
  key1: System.get_env("APP_KEY1", "final fallback 1"),
  key2: System.get_env("APP_KEY2", "final fallback 2")
```

But Mobilizon itself as a *lot* of [configuration options](https://docs.joinmobilizon.org/administration/configure/reference/), and this is not even referencing configuration options from its 134 dependencies, so this does not seems feasible either.

I might have missed something, though.

---

> I'm not sure I understand your point about copying the wrapper and pointing to the wrong location. The wrapper has an absolute path `/tmp` so it shouldn't point to a different location?

The issue wasn't about the `/tmp` variable, but with the path of the executable itself. If the derivation of `buildMix` is built under `/nix/store/aaaaaaaa-package-0.0.1/` and if we kept the `wrapProgram` the wrapper would look something like this:

```bash
#! /nix/store/.../bin/bash -e
export RELEASE_TMP=${RELEASE_TMP-'/tmp'}
exec -a "$0" "/nix/store/aaaaaaaa-package-0.0.1/bin/.package-wrapped"  "$@"
```

Then, I wanted to override the `runtime.exs` so I copied every file onto `/nix/store/bbbbbbbb-package-with-config-0.0.1/` and modified the `runtime.exs`. But the wrapper stayed the same and still called `/nix/store/aaaaaaaa-package-0.0.1/bin/.package-wrapped`, and it leads the package to load the empty `runtime.exs` that was in the previous `aaaaaaaa` store path.
