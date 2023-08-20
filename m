From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] etlegacy: fix and refactor
Date: Sun, 20 Aug 2023 08:56:45 +0000
Message-ID: <250249.rc1299339386@nixpkgs.nixlore.dev>
In-Reply-To: <250249.patch.2836fd6fce60@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev> <250249.patch.2836fd6fce60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249#discussion_r1299339386
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -1,138 +1,134 @@
> [...]
> -    if [ "$1" = "describe" ]; then
> -      echo "${version}"
> -    fi
> -  '';
> -  mainProgram =
> -    if stdenv.hostPlatform.system == "i686-linux"
> -    then "etl.i386"
> -    else "etl.x86_64";

I liked that the above enabled me to have both 64-bit and 32-bit (via `pkgsi686Linux`) versions installed without a collision on the executable - I can execute either executable to launch that version (and also can choose either `.desktop` file).  I admit that's probably not a particularly strong need though and of course an override could restore distinct executable names if versions for multiple architectures were installed.

However, it also meant we could just use upstream's `.desktop` file instead of deleting theirs and taking responsibility for a new one as part of this build.
