From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goxel: 0.10.8 -> 0.11.0, use make install
Date: Tue, 16 Aug 2022 13:24:23 +0000
Message-ID: <186930.rc946773918@nixpkgs.nixlore.dev>
In-Reply-To: <186930.rc946761758@nixpkgs.nixlore.dev>
References: <186930@nixpkgs.nixlore.dev> <186930.rc946761758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186930#discussion_r946773918
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/goxel/default.nix b/pkgs/applications/graphics/goxel/default.nix
> @@ -3,28 +3,29 @@
> [...]
>    buildInputs = [ glfw3 gtk3 libpng12 ];
> -  NIX_LDFLAGS = "-lpthread";
>  
>    buildPhase = ''
> +    runHook preBuild
>      make release
> +    runHook postBuild
>    '';

Nevermind, this will probably trigger scons' build phase. and there's only `dontUseSconsInstall`, so it can't be overridden that way
