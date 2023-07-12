From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feature/idea ultimate aarch64 linux
Date: Wed, 12 Jul 2023 12:04:00 +0000
Message-ID: <243053.rc1261077427@nixpkgs.nixlore.dev>
In-Reply-To: <243053.patch.43ccd3296dd4@nixpkgs.nixlore.dev>
References: <243053@nixpkgs.nixlore.dev> <243053.patch.43ccd3296dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243053#discussion_r1261077427
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
> @@ -183,7 +200,12 @@ in stdenv.mkDerivation rec {
>      jar uf gluegen-rt.jar module-info.class
>      rm module-info.class module-info.java
>      mkdir lib
> -    extract_jar "$JOGAMP_DIR"/gluegen-rt-natives-"$OS"-"$DEPS_ARCH".jar lib natives/"$OS"-"$DEPS_ARCH"
> +
> +
> +    if [ "$OS" == "macosx" ] || [ "$TARGET_ARCH" == "x86_64" ]; then

Add comment about why only these platforms need special handling.
