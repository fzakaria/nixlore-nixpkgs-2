From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Tue, 29 Nov 2022 00:14:17 +0000
Message-ID: <202015.rc1034176551@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1034122231@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1034122231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1034176551
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtpbfimageplugin/default.nix b/pkgs/development/libraries/qtpbfimageplugin/default.nix
> @@ -23,9 +23,15 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace pbfplugin.pro \
> +      --replace '$$PROTOBUF/include' '${protobuf}/include' \
>        --replace '$$PROTOBUF/lib/libprotobuf-lite.a' '${protobuf}/lib/libprotobuf-lite.dylib'
>    '';
>  
> +  qmakeFlags = lib.optionals stdenv.isDarwin [
> +    "CONFIG+=c++17"
> +    "QMAKE_MACOSX_DEPLOYMENT_TARGET=10.15"

I don't think so, it's just to avoid an error (in the comment) mentioning macOS 10.15. Also, this package seems to rely on Xcode Command Line Tools. Should we mark this as broken for now?
