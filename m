From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 18:52:54 +0000
Message-ID: <196624.rc998598633@nixpkgs.nixlore.dev>
In-Reply-To: <196624.rc998592655@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.rc998592655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998598633
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +          glfw
> +          openal
> +          stdenv.cc.cc.lib
> +        ];
> +    in ''
> +      # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
> +      wrapQtApp $out/bin/prismlauncher \
> +        --set LD_LIBRARY_PATH /run/opengl-driver/lib:${libpath} \

Think it launches a bunch of more dynamic stuff / downloaded things that won't have the right runpath, so it needs to be in the wrapper?
