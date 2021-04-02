From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhexen2: init at 1.5.9
Date: Fri, 02 Apr 2021 23:48:13 +0000
Message-ID: <118368.rc606508794@nixpkgs.nixlore.dev>
In-Reply-To: <118368.patch.32b1dddd1835@nixpkgs.nixlore.dev>
References: <118368@nixpkgs.nixlore.dev> <118368.patch.32b1dddd1835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118368#discussion_r606508794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/uhexen2/default.nix b/pkgs/games/uhexen2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    make -C engine/hexenworld/client glhw
> +    make -C engine/hexenworld/client clean
> +    make -C engine/hexenworld/client hw
> +    make -C engine/hexenworld/server
> +
> +    make -C h2patch/
> +  '';

Can this be simplified? Can we use preBuild and makeFlags instead? Also it is missing -j$NIX_BUILD_CORES.
