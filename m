From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Elixir configuration settings format
Date: Sun, 11 Apr 2021 12:18:26 +0000
Message-ID: <119049.c817298288@nixpkgs.nixlore.dev>
In-Reply-To: <119049@nixpkgs.nixlore.dev>
References: <119049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049#issuecomment-817298288
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or perhaps add the package you are working on at the same time?

I have added the draft PR https://github.com/NixOS/nixpkgs/pull/119132 that packages Mobilizon with its own NixOS module, so it uses `elixirConf`. I thought this was a good compromise.

If you want to just test the `elixirConf` facility, here's what you can do:
```sh
% cd <path/to>/nixpkgs # needs to be checked out to  #119132 for using the Mobilizon config
% nix repl .
> format = pkgs.formats.elixirConf {}
> :b format.generate "mobilizon-config.exs" nixosTests.mobilizon.nodes.machine.config.services.mobilizon.settings

this derivation produced the following outputs:
  out -> /nix/store/arl1bpi1iq4syc45zjh1pa1w4hqp9plq-mobilizon-config.exs

> :b format.generate "test-config.exs" { Have.Fun = { "with" = format.lib.mkMap { this = format.lib.mkAtom ":format"; }; }; }

this derivation produced the following outputs:
  out -> /nix/store/1fl14j016m27z182nadr91dcckhafvzl-test-config.exs
```
