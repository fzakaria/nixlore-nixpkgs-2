From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zasm: 4.2.6 -> 4.4.7, fix darwin build and cross-compilation
Date: Wed, 17 Feb 2021 15:47:58 +0000
Message-ID: <113402.rc577723191@nixpkgs.nixlore.dev>
In-Reply-To: <113402.patch.05ce344fe1e6@nixpkgs.nixlore.dev>
References: <113402@nixpkgs.nixlore.dev> <113402.patch.05ce344fe1e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113402#discussion_r577723191
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zasm/default.nix b/pkgs/development/compilers/zasm/default.nix
> @@ -23,22 +25,23 @@ stdenv.mkDerivation {
> [...]
> -    description = "Z80 / 8080 assembler (for unix-style OS)";
> +    description = "Z80 / 8080 / Z180 assembler (for unix-style OS)";
>      homepage = "https://k1.spdns.de/Develop/Projects/zasm/Distributions/";
>      license = licenses.bsd2;
>      maintainers = [ maintainers.turbomack ];
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;
>      badPlatforms = platforms.aarch64;

if you want to try aarch please remove the badPlatforms from here and we can try it using OfBorg build
