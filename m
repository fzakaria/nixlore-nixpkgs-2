From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teeworlds: build on macOS
Date: Tue, 03 Jan 2023 08:12:40 +0000
Message-ID: <208826.rc1060350047@nixpkgs.nixlore.dev>
In-Reply-To: <208826.patch.38cb19ace8a9@nixpkgs.nixlore.dev>
References: <208826@nixpkgs.nixlore.dev> <208826.patch.38cb19ace8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208826#discussion_r1060350047
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
> @@ -20,21 +22,48 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # Quote nonsense is a workaround for https://github.com/NixOS/nix/issues/661
> +    substituteInPlace 'other/bundle/client/Info.plist.in' \
> +      --replace ${"'"}''${TARGET_CLIENT}' 'teeworlds' \
> +      --replace ${"'"}''${PROJECT_VERSION}' '${version}'
> +
> +    # Apply https://github.com/teeworlds/teeworlds/commit/86d6687ef07f7f05457a7f67537b650656b13820
> +    # Can't use fetchpatch or fetchpatch2 because of https://github.com/NixOS/nixpkgs/issues/32084

Why not `patch -p1` the patch?
