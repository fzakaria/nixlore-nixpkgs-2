From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: 11.3o -> 12.0u
Date: Sun, 21 Aug 2022 03:34:16 +0000
Message-ID: <187634.rc950781192@nixpkgs.nixlore.dev>
In-Reply-To: <187634.rc950772148@nixpkgs.nixlore.dev>
References: <187634@nixpkgs.nixlore.dev> <187634.rc950772148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187634#discussion_r950781192
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hyperrogue/default.nix b/pkgs/games/hyperrogue/default.nix
> @@ -1,20 +1,27 @@
> [...]
>    };
>  
> -  CPPFLAGS = "-I${lib.getDev SDL}/include/SDL";
> +  CXXFLAGS = [
> +    "-I${lib.getDev SDL}/include/SDL"
> +    "-DHYPERPATH='\"${placeholder "out"}/share/hyperrogue/\"'"
> +    "-DRESOURCEDESTDIR=HYPERPATH"
> +    "-DHYPERFONTPATH='\"${dejavu_fonts}/share/fonts/truetype/\"'"

These quotes are actually necessary; the macros need to expand to string literals or something else that would be valid C++ code.
