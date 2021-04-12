From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 08:42:31 +0000
Message-ID: <119132.c817613931@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-817613931
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada You reminded me that I wanted to talk about the `runtime.exs` case with Mobilizon, but then forgot, by bad...

I think Mobilizon's way of handling configuration since 1.1.0 is just straight up better than using `runtime.exs`, they added a configuration provider that allows you to load configuration from `/etc/mobilizon/config.exs` (better for NixOS since we don't have to modify a file in the Nix store), or load a configuration from a file specified in the `$MOBILIZON_CONFIG_PATH` environment variable (even better IMHO).

But about having an upstream configuration which will fetch environment variables for configuration values, I just don't think it's feasible, unfortunately, there simply are to much configuration variables (it would mean a lot of work upstream to add an environment variable for everything, and work downstream to keep up to date). Also this poses some type issues, since the configuration is rich in type, but environment variables are only strings, complex configuration options would need to be parsed, and we kinda go back to the same problem. (For example, I don't see a simple way of using env variables to configure [Mobilizon resource providers](https://docs.joinmobilizon.org/administration/configure/resource_providers/))

I'm probably biased, but if we're just thinking about the configuration part, apart from having to specify Elixir types, the definition and configuration of Mobilizon's options look like an idiomatic RFC42-style NixOS module.
