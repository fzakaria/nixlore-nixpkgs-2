From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang and elixir broken on macOS Sonoma
Date: Mon, 02 Oct 2023 21:54:17 +0000
Message-ID: <257880.c1743824091@nixpkgs.nixlore.dev>
In-Reply-To: <257880@nixpkgs.nixlore.dev>
References: <257880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257880#issuecomment-1743824091
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plug-n-play for lazy nix users (like me) that want to use elixir-ls, as it doesn’t support R26:

```nix
{pkgs,…}: let
  erl = pkgs.beam.interpreters.erlang_25.overrideAttrs (old: {
    configureFlags = [“—disable-jit”] ++ old.configureFlags;
  });
  beam = pkgs.beam.packagesWith erl;
in beam.elixir-ls;
```

notice that it will build/compile erlang from source, so it will take a while!
