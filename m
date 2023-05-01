From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbdoom-3-bfg: 1.4.0 -> 1.5.0
Date: Mon, 01 May 2023 17:42:08 +0000
Message-ID: <228952.rc1181750209@nixpkgs.nixlore.dev>
In-Reply-To: <228952.rc1181734834@nixpkgs.nixlore.dev>
References: <228952@nixpkgs.nixlore.dev> <228952.rc1181734834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228952#discussion_r1181750209
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rbdoom-3-bfg/default.nix b/pkgs/games/rbdoom-3-bfg/default.nix
> @@ -52,6 +43,11 @@ stdenv.mkDerivation rec {
>      zlib
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace neo/extern/nvrhi/tools/shaderCompiler/CMakeLists.txt \
> +      --replace "AppleClang" "Clang"
> +  '';

fixed
