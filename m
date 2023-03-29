From: "lewalkingdad" <lewalkingdad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.idea-ultimate - aarch64-linux
Date: Wed, 29 Mar 2023 01:04:00 +0000
Message-ID: <222947.rc1151293400@nixpkgs.nixlore.dev>
In-Reply-To: <222947.rc1150631304@nixpkgs.nixlore.dev>
References: <222947@nixpkgs.nixlore.dev> <222947.rc1150631304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222947#discussion_r1151293400
X-GitHub-Login: lewalkingdad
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

It seems like it, it's backported from the original script (from the JetBrains repo). Without it, the aarch64 build would fail IIRC. 

Taken from : https://github.com/JetBrains/jcef/blob/dev/jb/tools/common/create_modules.sh#L46
