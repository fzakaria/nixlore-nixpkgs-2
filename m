From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teeworlds: build on macOS
Date: Tue, 03 Jan 2023 20:23:01 +0000
Message-ID: <208826.rc1060927802@nixpkgs.nixlore.dev>
In-Reply-To: <208826.rc1060350047@nixpkgs.nixlore.dev>
References: <208826@nixpkgs.nixlore.dev> <208826.rc1060350047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208826#discussion_r1060927802
X-GitHub-Login: Luflosi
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

I guess I can put the patch into the list of `patches`, no need to use `patch -p1`. I don't want to use `fetchurl` to fetch the patch because
> Using fetchurl for dynamically generated patches (e.g. those from GitHub) is not safe since the file can change in the future

(from https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-727223713)
so I included the patch as a file instead.
