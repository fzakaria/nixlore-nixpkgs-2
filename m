From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sat, 04 Sep 2021 19:48:50 +0000
Message-ID: <136107.rc702321626@nixpkgs.nixlore.dev>
In-Reply-To: <136107.rc702262278@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev> <136107.rc702262278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#discussion_r702321626
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -77,35 +77,251 @@ self: super: let
> [...]
> +    ];
> +    NIX_CFLAGS_COMPILE = "-DG_LOG_DOMAIN=\"\"\"\"";
> +  });
> +
> +  at-spi2-core = super.at-spi2-core.overrideAttrs (old: {
> +    NIX_MESON_DEPENDENCY_STATIC = true;
> +    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
> +      super.mesonShlibsToStaticHook

actually putting this in propagatedBuildInputs is wrong because it also affects transitive dependencies. What about incorporating this to pkgs/development/tools/build-managers/meson/setup-hook.sh gated behind `if [ -n $mesonForceReplaceSharedLibsByStaticLibs ]` and `$mesonForceReplaceSharedLibsByStaticLibs` defaults to `targetPlatform.isStatic`  (you can pass the value from nix to setup-hook.sh by using the fact that according to the doc of setupHook https://nixos.org/manual/nixpkgs/stable/#ssec-fixup-phase @envvar@ is replaced by the value of envvar during the build of meson)
