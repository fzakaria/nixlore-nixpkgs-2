From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `matrix-synapse` 1.86.0 unable to launch: `sqlite3.IntegrityError: UNIQUE constraint failed: temp_user_filters.user_id`
Date: Wed, 28 Jun 2023 21:20:28 +0000
Message-ID: <239833.c1612120448@nixpkgs.nixlore.dev>
In-Reply-To: <239833@nixpkgs.nixlore.dev>
References: <239833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239833#issuecomment-1612120448
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@egasimus, you can avoid the rebuild by using an overlay to override the package with the version from the older, working release:

```nix
{
  nixpkgs.overlays = let
    pinned = import (builtins.fetchTarball {
      name = "nixos-22.11-working-matrix";
      url = "https://github.com/nixos/nixpkgs/archive/03091c9ffd7033ea855d0216111c4a9975c5780f.tar.gz";
      sha256 = "1xawkcf31r7a9hdrrqpsyz9c9lnchy2msv2pkcsvcxkxay9sjm7c";
    }) {
      config = config.nixpkgs.config;
    };
  in [
    (final: prev: {
      matrix-synapse = pinned.matrix-synapse;
    })
  ];
}
```
