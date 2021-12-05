From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yasm: fix cross build
Date: Sun, 05 Dec 2021 00:03:56 +0000
Message-ID: <148647.rc762492404@nixpkgs.nixlore.dev>
In-Reply-To: <148647.patch.ab1486ac1d4f@nixpkgs.nixlore.dev>
References: <148647@nixpkgs.nixlore.dev> <148647.patch.ab1486ac1d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148647#discussion_r762492404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yasm/default.nix b/pkgs/development/compilers/yasm/default.nix
> @@ -15,4 +15,6 @@ stdenv.mkDerivation rec {
>      license = licenses.bsd2;
>      platforms = platforms.unix;
>    };
> +
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];

meta should be last and this must also target staging.
