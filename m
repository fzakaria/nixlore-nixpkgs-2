From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Tue, 29 Nov 2022 00:24:13 +0000
Message-ID: <202015.rc1034181078@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1034122231@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1034122231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1034181078
X-GitHub-Login: SuperSandro2000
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

If it doesn't work sure. We can always revisit it. Also this keeps the scope of this PR manageable.
