From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bear: fix
Date: Tue, 05 Sep 2023 02:39:34 +0000
Message-ID: <238531.rc1315305285@nixpkgs.nixlore.dev>
In-Reply-To: <238531.patch.c26b580c8cb6@nixpkgs.nixlore.dev>
References: <238531@nixpkgs.nixlore.dev> <238531.patch.c26b580c8cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238531#discussion_r1315305285
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bear/default.nix b/pkgs/development/tools/build-managers/bear/default.nix
> @@ -40,11 +52,29 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # /usr/bin/env is used in test commands and embedded scripts.
> +    find test -name '*.sh' \
> +      -exec sed -ie 's|/usr/bin/env|${coreutils}/bin/env|g' {} +
> +  '';
> +
> +  # Functional tests use loopback networking.
> +  __darwinAllowLocalNetworking = true;

Is this some env var?
