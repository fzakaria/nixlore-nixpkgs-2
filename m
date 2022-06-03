From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Fri, 03 Jun 2022 17:56:06 +0000
Message-ID: <172150.rc889205178@nixpkgs.nixlore.dev>
In-Reply-To: <172150.patch.61b4600bd750@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev> <172150.patch.61b4600bd750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#discussion_r889205178
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mysocketw/default.nix b/pkgs/development/libraries/mysocketw/default.nix
> @@ -1,10 +1,20 @@
> [...]
>  , openssl
>  , cmake
>  }:
>  
> +let
> +
> +  joinpaths-src = fetchurl {
> +    url = "https://AnotherFoxGuy.com/CMakeCM/modules/JoinPaths.cmake";

Might be better to fetch it from a stable URL: https://github.com/AnotherFoxGuy/CMakeCM/raw/afe41f4536ae21f6f11f83e8c0b8b8c450ef1332/modules/JoinPaths.cmake
