From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sat, 13 Aug 2022 19:58:07 +0000
Message-ID: <186484.rc945184394@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r945184394
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/serenity/bootstrap-build/default.nix b/pkgs/os-specific/serenity/bootstrap-build/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    runHook preConfigure
> +
> +    export SERENITY_SOURCE_DIR=$PWD
> +    mkdir -p Toolchain/Local
> +    ln -s ${bootstrap-toolchain} Toolchain/Local/${serenity_arch}
> +    patchShebangs Meta/
> +
> +    cmake -S Meta/CMake/Superbuild -B Build/superbuild -GNinja \

I think it would be preferrable to let `cmakeConfigurePhase` invoke `cmake`, if possible. Otherwise note why not in a comment.
