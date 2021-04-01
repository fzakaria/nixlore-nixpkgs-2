From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 01 Apr 2021 20:19:06 +0000
Message-ID: <112477.c812148802@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-812148802
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is awesome @happysalada! I've managed to use it to (sloppily) get elixir-ls packaged! It is kind of a special case, as it relies on some custom release tasks...

For your own testing purposes, my derivation is below:

```nix
        erlangPackages.mixRelease {
          pname = "elixir-ls";
          version = "v0.6.5";
          src = pkgs.fetchFromGitHub {
            owner = "elixir-lsp";
            repo = "elixir-ls";
            rev = "v0.6.5";
            sha256 = "sha256-3M0M/L2m9P9YYngCHcQBhnRPgr23Esj1Foyl2kQDJ2Y=";
          };
          installPhase = ''
            runHook preInstall
            mkdir -p $out/bin
            mix do compile --no-deps-check, elixir_ls.release -o "$out/bin"

            touch $out/bin/elixir-ls.bat

            mkdir -p $out/releases
            touch $out/releases/COOKIE

            mv "$out/bin/language_server.sh" "$out/bin/elixir-ls"
            runHook postInstall
          '';
          mixDeps = erlangPackages.fetchMixDeps {
            pname = "elixir-ls-deps";
            version = "v0.6.5";
            src = pkgs.fetchFromGitHub {
              owner = "elixir-lsp";
              repo = "elixir-ls";
              rev = "v0.6.5";
              sha256 = "sha256-3M0M/L2m9P9YYngCHcQBhnRPgr23Esj1Foyl2kQDJ2Y=";
            };
            sha256 = "fXdo/hKEMJVqZGbKgP8bcCsmlQT/4lO9YM5AdQo7G08=";
          };
        }
```
