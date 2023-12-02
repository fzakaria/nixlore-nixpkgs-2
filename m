From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libcdr:_0.1.6_=E2=86=92_0.1.7,_fix_cross-compil?= =?utf-8?q?ation?=
Date: Sat, 02 Dec 2023 19:14:07 +0000
Message-ID: <188954.rc1412856919@nixpkgs.nixlore.dev>
In-Reply-To: <188954.patch.79944c7aff43@nixpkgs.nixlore.dev>
References: <188954@nixpkgs.nixlore.dev> <188954.patch.79944c7aff43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188954#discussion_r1412856919
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgsf/default.nix b/pkgs/development/libraries/libgsf/default.nix
> @@ -21,12 +23,26 @@ stdenv.mkDerivation rec {
> [...]
> +    rev = "LIBGSF_${lib.replaceStrings ["."] ["_"] version}";
> +    hash = "sha256-6RP2DJWcDQ8dkKtcPxAkRsS7jSvvLoDNZHXiDJwR8Eg=";
>    };
>  
> +  postPatch = ''
> +    # Fix cross-compilation
> +    substituteInPlace configure.ac \
> +      --replace "AC_PATH_PROG(PKG_CONFIG, pkg-config, no)" \

Was there any attempt in upstreaming this?
