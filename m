From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Thu, 05 Jan 2023 00:06:55 +0000
Message-ID: <140774.c1371565125@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1371565125
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those wondering, the workaround meanwhile is to override your haskell package set as follows:

```nix
            let
              # Workaround for https://github.com/NixOS/nixpkgs/issues/140774
              fixCyclicReference = drv:
                pkgs.haskell.lib.overrideCabal drv (_: {
                  enableSeparateBinOutput = false;
                });
            in
            self: super: {
              ghcid = fixCyclicReference super.ghcid;
              haskell-language-server = super.haskell-language-server.overrideScope (lself: lsuper: {
                ormolu = fixCyclicReference super.ormolu;
              });
            }
```

See https://github.com/srid/haskell-template/pull/79
