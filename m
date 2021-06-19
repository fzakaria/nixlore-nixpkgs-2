From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: hardcode jdk paths and use latest jdk by default
Date: Sat, 19 Jun 2021 19:14:57 +0000
Message-ID: <127456.rc654830165@nixpkgs.nixlore.dev>
In-Reply-To: <127456.rc654811055@nixpkgs.nixlore.dev>
References: <127456@nixpkgs.nixlore.dev> <127456.rc654811055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127456#discussion_r654830165
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
> @@ -14,7 +13,13 @@ in mkDerivation rec {
>      fetchSubmodules = true;
>    };
>    nativeBuildInputs = [ cmake file makeWrapper ];
> -  buildInputs = [ qtbase jdk zlib ];
> +  buildInputs = [ qtbase jdk8 zlib ];
> +
> +  postPatch = ''

I will have to test this to ensure it doesn't break things like modded forge installations. There are plenty of older minecraft configurations (especially modded ones) that rely on the hotspot jre version 8 from oracle.
