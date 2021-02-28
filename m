From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: 23.1.4 -> 23.2.6, 22.3 -> 22.3.4.16, 21.3.8.3 -> 21.3.8.21
Date: Sun, 28 Feb 2021 18:41:03 +0000
Message-ID: <114589.c787499991@nixpkgs.nixlore.dev>
In-Reply-To: <114589@nixpkgs.nixlore.dev>
References: <114589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114589#issuecomment-787499991
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error I'm getting before anything starts to build with `nixpkgs-review`:

```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /Users/bobrik/.cache/nixpkgs-review/pr-114589/build.nix
error: --- Error --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
getting attributes of path '/usr/lib/libSystem.B.dylib: No such file or directory
(use '--show-trace' to show detailed location information)

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/114589

21 packages failed to build:
asls elixir elixir_1_10 elixir_1_7 elixir_1_8 elixir_1_9 erlang erlangR20 erlangR21 erlangR22 erlang_javac erlang_nox erlang_odbc erlang_odbc_javac lfe mercury rabbitmq-server rebar rebar3 relxExe tsung
```

This doesn't seem like something I broke.

I can build `erlangR22` with `nix-env`:

```
$ nix-env --file . --install --attr erlangR22
installing 'erlang-22.3.4.16'
...
```
