From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 26 Apr 2021 15:31:02 +0000
Message-ID: <119132.rc620409126@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc619955711@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc619955711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r620409126
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,358 @@
> [...]
> +                    '';
> +                    description = ''
> +                      The email for the Reply-To: header in emails
> +                    '';
> +                  };
> +                };
> +
> +                "Mobilizon.Storage.Repo" = {

No need to apologize, I'm more than happy to use this PR as a way of figuring out how to package Elixir software for NixOS.

In this PR, there was no need to set any environment variable for instructing Mobilizon to connect to the database. Mobilizon uses Ecto, through the module `Mobilizon.Storage.Repo`. It therefore adds configuration options under `:mobilizon` -> `Mobilizon.Storage.Repo`, with [these values](https://hexdocs.pm/ecto_sql/Ecto.Adapters.Postgres.html) available. I wanted to connect to Postgres using UNIX socket, so I just had to set a default for the `socket_dir` value. This gets converted, along all other configuration in `settings`, into an Elixir configuration using the code from #119049. If it were any other app, I would have then placed this configuration into the `runtime.exs` file, like we discussed a while ago, but since Mobilizon added a [way](https://framagit.org/framasoft/mobilizon/-/blob/1.1.1/mix.exs#L36) to [load external configuration files](https://framagit.org/framasoft/mobilizon/-/blob/1.1.1/lib/config_provider.ex), I used that instead.

As far as I know, you could configure the database configuration using environment variables here 2 different ways:

- Using variables that are read from the Postgrex library, which is what the Ecto Postgres adapter uses, but to me, the fact that Ecto uses Postgrex is an implementation detail, so we shouldn't rely on that.
- If from anywhere in the configuration, we have a snippet like this:

```elixir
import Config

config :mobilizon, Mobilizon.Storage.Repo,
  username: System.get_env("MOBILIZON_DATABASE_USERNAME", "mobilizon"),
  password: System.get_env("MOBILIZON_DATABASE_PASSWORD", "mobilizon"),
  # ...
```

But upstream this is set only in `dev.exs`, which we're not using, or in `docker.exs` which we could use, but at the end of the day, we have a system with which we can set any configuration option, generically, for any Elixir app, which is more direct than adding an indirection through an environment variable.

I hope this is clears up the magic, and I hope you didn't mind me going into too much detail.

IIRC SetCredential and LoadCredentials are a very recent feature of systemd (>= 247), which is probably why it's not really common in NixOS yet. I have also yet to investigate how it works / how we could use it in NixOS. For reference, a discussion was started here: https://github.com/NixOS/nixpkgs/issues/102397
