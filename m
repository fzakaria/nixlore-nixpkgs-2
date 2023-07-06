From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db: fix build on Darwin and clang 16
Date: Thu, 06 Jul 2023 22:37:49 +0000
Message-ID: <241178.rc1254991174@nixpkgs.nixlore.dev>
In-Reply-To: <241178.rc1254926020@nixpkgs.nixlore.dev>
References: <241178@nixpkgs.nixlore.dev> <241178.rc1254926020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241178#discussion_r1254991174
X-GitHub-Login: reckenrode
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

I can see if it works on Linux and open a PR to make it unconditional if there are no issues.
