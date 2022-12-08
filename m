From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring: 105.0.1-1486-g8581792 -> 106.0
Date: Thu, 08 Dec 2022 22:54:30 +0000
Message-ID: <205214.rc1043899360@nixpkgs.nixlore.dev>
In-Reply-To: <205214.patch.cde03e66796b@nixpkgs.nixlore.dev>
References: <205214@nixpkgs.nixlore.dev> <205214.patch.cde03e66796b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205214#discussion_r1043899360
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/spring/default.nix b/pkgs/games/spring/default.nix
> @@ -68,41 +56,36 @@ stdenv.mkDerivation rec {
> [...]
> -  ++ lib.optional withAI python;
> -
> -  NIX_CFLAGS_COMPILE = "-fpermissive"; # GL header minor incompatibility
> +  ++ lib.optionals withAI [ python3 jdk ];
>  
>    postInstall = ''
>      wrapProgram "$out/bin/spring" \
> -      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc systemd ]}"

Searched in the repo and didn't find any mention of systemd usage except for an unrelated service that they use in their buildbot. Also the games looks like it works fine without it.
