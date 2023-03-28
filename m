From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.idea-ultimate - aarch64-linux
Date: Tue, 28 Mar 2023 13:39:52 +0000
Message-ID: <222947.rc1150631304@nixpkgs.nixlore.dev>
In-Reply-To: <222947.patch.32f09c8487ba@nixpkgs.nixlore.dev>
References: <222947@nixpkgs.nixlore.dev> <222947.patch.32f09c8487ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222947#discussion_r1150631304
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
> @@ -180,7 +198,12 @@ in stdenv.mkDerivation rec {
> [...]
>      mkdir lib
> -    extract_jar "$JOGAMP_DIR"/gluegen-rt-natives-"$OS"-"$DEPS_ARCH".jar lib natives/"$OS"-"$DEPS_ARCH"
> +
> +
> +    if [ "$OS" == "macosx" ] || [ "$TARGET_ARCH" == "x86_64" ]; then
> +        extract_jar "$JOGAMP_DIR"/gluegen-rt-natives-"$OS"-"$DEPS_ARCH".jar lib natives/"$OS"-"$DEPS_ARCH"
> +    fi
> +    jmod create --class-path gluegen-rt.jar --libs lib gluegen.rt.jmod

Can you explain the motivation for this? Are no native libs required at all for aarch64-linux?
