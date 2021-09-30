From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Poetry source link on https://search.nixos.org is pointing to poetry2nix
Date: Thu, 30 Sep 2021 02:23:15 +0000
Message-ID: <139951.c930697224@nixpkgs.nixlore.dev>
In-Reply-To: <139951@nixpkgs.nixlore.dev>
References: <139951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139951#issuecomment-930697224
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really a bigger issue in how source code locations are extracted and it isn't unique to Poetry/Poetry2nix.

The root cause is related to how `meta.position` is extracted: 
https://github.com/NixOS/nixpkgs/blob/b4cc2a2479a7ab0f6440b2e1319221920ef72699/pkgs/stdenv/generic/make-derivation.nix#L75-L80.
In this case `meta.position` is resolved to where Poetry2nix inherits descriptions from `pyproject.toml`/`poetry.lock`.

You can explicitly pass `pos` to `meta.position` which I just implemented in `poetry2nix`: https://github.com/nix-community/poetry2nix/pull/410.
