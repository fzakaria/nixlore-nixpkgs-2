From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: fix darwin build
Date: Sat, 15 May 2021 23:28:34 +0000
Message-ID: <122800.rc633017648@nixpkgs.nixlore.dev>
In-Reply-To: <122800.rc632998925@nixpkgs.nixlore.dev>
References: <122800@nixpkgs.nixlore.dev> <122800.rc632998925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122800#discussion_r633017648
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxxopts/default.nix b/pkgs/development/libraries/cxxopts/default.nix
> @@ -12,16 +12,21 @@ stdenv.mkDerivation rec {
> [...]
> +  dontUseCmakeBuildDir = true;
> +
>    meta = with lib; {
>      homepage = "https://github.com/jarro2783/cxxopts";
>      description = "Lightweight C++ GNU-style option parser library";
>      license = licenses.mit;
>      maintainers = [ maintainers.spease ];
> -    platforms = platforms.all;

probably because it's the default. But i don't think it detracts from readability since meta is at the bottom of the file anyway.
