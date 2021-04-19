From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] funkin: init at unstable-2021-04-02
Date: Mon, 19 Apr 2021 19:04:42 +0000
Message-ID: <116800.rc616105664@nixpkgs.nixlore.dev>
In-Reply-To: <116800.rc615983491@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev> <116800.rc615983491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800#discussion_r616105664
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

This should be pretty easy to do by adding a `setupHook` to the haxe* derivations.
