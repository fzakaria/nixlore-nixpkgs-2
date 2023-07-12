From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] johnny-reborn: init at unstable-2020-12-06
Date: Wed, 12 Jul 2023 12:22:46 +0000
Message-ID: <242958.rc1261098408@nixpkgs.nixlore.dev>
In-Reply-To: <242958.rc1260442531@nixpkgs.nixlore.dev>
References: <242958@nixpkgs.nixlore.dev> <242958.rc1260442531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242958#discussion_r1261098408
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/johnny-reborn/with-data.nix b/pkgs/applications/misc/johnny-reborn/with-data.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  sourceRoot = "source";
> +
> +  dontBuild = true;
> +
> +  installPhase = ''

It's the same thing with extra steps since their `runScript` becomes a derivation, their resources are in another derivation, and everything is symlinked to a fourth derivation. Meanwhile:
1. My solutions keep everything under 2 derivations;
2. There are a total of ZERO symlinks, everything is in its right place;
3. If I had "second" and "third" derivations like that, nobody else would be re-using it, the biggest advantage of saving disk-storage would be unprofitable.
