From: "egasimus" <egasimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `matrix-synapse` 1.86.0 unable to launch: `sqlite3.IntegrityError: UNIQUE constraint failed: temp_user_filters.user_id`
Date: Wed, 28 Jun 2023 15:09:37 +0000
Message-ID: <239833.c1611622048@nixpkgs.nixlore.dev>
In-Reply-To: <239833@nixpkgs.nixlore.dev>
References: <239833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239833#issuecomment-1611622048
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This rollback expression worked for me:

```nix
services.matrix-synapse.package = let
  version = "1.85.2";
  hash1 = "sha256-pFafBsisBPfpDnFYWcimUuBgfFVPZzLna3yHeqIBAAE";
  hash2 = "sha256-dnno+5Ma0YNYpmj3oZ5UG22uAanKwVT67BwQW+mHoFc=";
in pkgs.matrix-synapse.overrideAttrs (old: rec {
  inherit version;
  src = pkgs.fetchFromGitHub {
    owner = "matrix-org"; repo = "synapse"; rev = "v${version}"; hash = hash1;
  };
  cargoDeps = pkgs.rustPlatform.fetchCargoTarball {
    inherit src;
    name = "matrix-synapse-${version}"; hash = hash2;
  };
})
```
