From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db: fix build on Darwin and clang 16
Date: Fri, 07 Jul 2023 09:17:14 +0000
Message-ID: <241178.rc1255521727@nixpkgs.nixlore.dev>
In-Reply-To: <241178.rc1254926020@nixpkgs.nixlore.dev>
References: <241178@nixpkgs.nixlore.dev> <241178.rc1254926020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241178#discussion_r1255521727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/db/generic.nix b/pkgs/development/libraries/db/generic.nix
> @@ -19,10 +22,48 @@ stdenv.mkDerivation (rec {
>      sha256 = sha256;
>    };
>  
> +  # The provided configure script features `main` returning implicit `int`, which causes
> +  # configure checks to work incorrectly with clang 16.
> +  nativeBuildInputs = lib.optionals stdenv.cc.isClang [ autoreconfHook ];

That would be awesome!
