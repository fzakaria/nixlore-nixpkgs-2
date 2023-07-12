From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Wed, 12 Jul 2023 13:54:32 +0000
Message-ID: <242397.rc1261218852@nixpkgs.nixlore.dev>
In-Reply-To: <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1261218852
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -0,0 +1,74 @@
> [...]
> +    # https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1624227485
> +    # https://github.com/ziglang/zig/issues/14281#issuecomment-1624220653
> +
> +    # Many thanks to the Zig Foundation for their efforts!
> +
> +    local zigDefaultBuildFlags="-Drelease-safe -Dcpu=baseline"
> +
> +    zigBuildFlags="$zigDefaultBuildFlags $zigBuildFlags"

this could be an issue if the phase is run multiple times, or if buildPhase is overridden but installPhase is not
