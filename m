From: "smaximov" <smaximov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir LS is being built with incorrect OTP version when overriding elixir input
Date: Wed, 28 Jul 2021 13:26:21 +0000
Message-ID: <131815.c888308225@nixpkgs.nixlore.dev>
In-Reply-To: <131815@nixpkgs.nixlore.dev>
References: <131815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131815#issuecomment-888308225
X-GitHub-Login: smaximov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not use pkgs.beam.packages.erlangR23 as a root for all packages? 

Do you mean something like this?

```nix
        elixir-ls = (pkgs.beam.packagesWith erlang).elixir_ls.override {
          inherit elixir;
        };
```

It starts now without errors:
```console
$ elixir-ls                                                                                                                                                                                                                                                                 
Content-Length: 102

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Started ElixirLS v0.7.0","type":4}}Content-Length: 135

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Elixir version: \"1.11.4 (compiled with Erlang/OTP 23)\"","type":4}}Content-Length: 101

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"Erlang version: \"23\"","type":4}}Content-Length: 129

{"jsonrpc":"2.0","method":"window/logMessage","params":{"message":"ElixirLS compiled with Elixir 1.12.1 and erlang 23","type":4}}
```

But it's still compiled with a different Elixir version (1.12.1, not 1.11.4). Not sure if it can cause any issue though.
