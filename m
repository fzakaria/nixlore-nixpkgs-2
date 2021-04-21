From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] funkin: init at unstable-2021-04-02
Date: Wed, 21 Apr 2021 09:19:10 +0000
Message-ID: <116800.rc617348721@nixpkgs.nixlore.dev>
In-Reply-To: <116800.rc615983491@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev> <116800.rc615983491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800#discussion_r617348721
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/funkin/default.nix b/pkgs/games/funkin/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export HOME=$PWD
> +    export HXCPP_COMPILE_THREADS=${if enableParallelBuilding then "$NIX_BUILD_CORES" else "1"}

Err, hxcpp of course
