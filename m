From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: use wrapper.nix for the native package too
Date: Wed, 09 Nov 2022 05:26:59 +0000
Message-ID: <200337.rc1017442704@nixpkgs.nixlore.dev>
In-Reply-To: <200337.patch.b2f9cd34e754@nixpkgs.nixlore.dev>
References: <200337@nixpkgs.nixlore.dev> <200337.patch.b2f9cd34e754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200337#discussion_r1017442704
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
> @@ -9,50 +9,78 @@
> [...]
> -
> -      preConfigureHooks+=(override-pkg-config-gir-variables)
> -    EOF
> -  '';
> -})
> +# wrap both pkgsCrossX.buildPackages.gobject-introspection and {pkgs,pkgsSomethingExecutableOnBuildSystem).buildPackages.gobject-introspection
> +if (!stdenv.hostPlatform.canExecute stdenv.targetPlatform) && stdenv.targetPlatform.emulatorAvailable buildPackages then
> +  overridenUnwrappedGir.overrideAttrs

i'll convert this to not use overrideAttrs,, someday
