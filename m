From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0pre1175_ef6a75f -> 1.0.0-beta3
Date: Sun, 30 May 2021 02:32:36 +0000
Message-ID: <122665.rc642008255@nixpkgs.nixlore.dev>
In-Reply-To: <122665.rc637334330@nixpkgs.nixlore.dev>
References: <122665@nixpkgs.nixlore.dev> <122665.rc637334330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122665#discussion_r642008255
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,61 +1,70 @@
> [...]
> +    ./disable-luajit-file-download.patch
> +  ];
>    postPatch = ''
> -    substituteInPlace Makefile \
> -      --replace '-lcurses' '-lncurses'
> -
>      substituteInPlace src/terralib.lua \
>        --subst-var-by NIX_LIBC_INCLUDE ${lib.getDev stdenv.cc.libc}/include

Okay, figured out how I'm doing this. The issue is that CMake does not pass outside environment variables into tests unless they're specified in the test properties. I'm putting together a substitution to add it in. Should have it for you later today.
