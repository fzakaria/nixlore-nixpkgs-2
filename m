From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bear: fix
Date: Tue, 05 Sep 2023 17:55:46 +0000
Message-ID: <238531.rc1316217603@nixpkgs.nixlore.dev>
In-Reply-To: <238531.rc1315305285@nixpkgs.nixlore.dev>
References: <238531@nixpkgs.nixlore.dev> <238531.rc1315305285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238531#discussion_r1316217603
X-GitHub-Login: emilazy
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

It is a Nix-handled primitive derivation attribute: https://github.com/NixOS/nix/blob/f878b422b0b245d62593a909173b10b2b0588eaf/src/libstore/build/local-derivation-goal.cc#L2110; there are other uses in the Nixpkgs tree already.

Sorry for dropping the ball on this PR; I have been busy with moving lately and will endeavour to get back to it (and my other Nix work) in the next few weeks.
