From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zod: 2011-03-18 -> 2011-09-06
Date: Mon, 17 May 2021 16:00:25 +0000
Message-ID: <123180.rc633660921@nixpkgs.nixlore.dev>
In-Reply-To: <123180.patch.a75e32a0d077@nixpkgs.nixlore.dev>
References: <123180@nixpkgs.nixlore.dev> <123180.patch.a75e32a0d077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123180#discussion_r633660921
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/zod/default.nix b/pkgs/games/zod/default.nix
> @@ -1,46 +1,105 @@
> [...]
> +  zod_launcher = stdenv.mkDerivation rec {
> +      inherit name version src nativeBuildInputs buildInputs zod_engine zod_map_editor;
> +      pname = "${name}-launcher";
> +      # This is necessary because the zod_launcher has terrible fixed-width window
> +      # the Idea is to apply the scalingFactor to all positions and sizes and I tested 1,2,3 and 4
> +      # 2,3,4 look acceptable on my 4k monitor and 1 is unreadable.
> +      # also the ./ in the run command is removed to have easier time starting the game
> +      patchPhase = ''

Don't overwrite `patchPhase`, as it (probably?) breaks `patches`, use `postPatch` instead.
