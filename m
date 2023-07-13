From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_ls: 0.14.6 -> 0.15.1
Date: Thu, 13 Jul 2023 15:59:10 +0000
Message-ID: <241108.c1634502980@nixpkgs.nixlore.dev>
In-Reply-To: <241108@nixpkgs.nixlore.dev>
References: <241108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241108#issuecomment-1634502980
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MartinElvar I took a very brief look at the [0.15.1 changelog](https://github.com/elixir-lsp/elixir-ls/compare/v0.14.6...v0.15.1) and nothing struck me as obviously related to what you're seeing. Could you please review the open issues upstream and perhaps create one on the elixir-ls board to see if it is a problem the authors recognize?

Two wrinkles I can volunteer now - I do not use `asdf-elixir` or have it installed, but I have a project on OTP 26.0.2 / Elixir 1.15.2 that has a working `elixir-ls` experience for me using this definition. The caveat is that I am deliberately rebuilding the `elixir-ls` derivation using those specific Erlang/Elixir inputs when I use it with that particular project. The Nix code in question starts [here](https://github.com/shanesveller/nix-beam-flakes/blob/19eeceadc931a1899b339e2be7eefa1de5d7c0cf/parts/language-server.nix#L44-L46), but if someone follows it down through the abstractions I wrote locally and with `flake-parts` help, it's roughly equivalent to something like this:

```nix
with nixpkgs; (beam.packagesWith beam.interpreters.erlang_26).elixir-ls.override { elixir = beam.interpreters.elixir_1_15; }
```
