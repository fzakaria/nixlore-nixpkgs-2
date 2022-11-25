From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aspino, avy, glucose: fix build
Date: Fri, 25 Nov 2022 15:50:06 +0000
Message-ID: <198871.rc1032566692@nixpkgs.nixlore.dev>
In-Reply-To: <198871.rc1010689134@nixpkgs.nixlore.dev>
References: <198871@nixpkgs.nixlore.dev> <198871.rc1010689134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198871#discussion_r1032566692
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/aspino/default.nix b/pkgs/applications/science/logic/aspino/default.nix
> @@ -23,7 +23,10 @@ stdenv.mkDerivation {
> [...]
>      substituteInPlace Makefile \
>        --replace "GCC = g++" "GCC = c++"
> -
> +    substituteInPlace src/main.cc \
> +      --replace "defined(__linux__)" "defined(__linux__) && defined(__x86_64__)"
> +    substituteInPlace src/MaxSatSolver.cc \
> +      --replace "occ[i][sign(softLiterals[j])] > 0" "occ[i][sign(softLiterals[j])] != 0"
>      patchShebangs .

I think we can even remove patchShebangs: #!/bin/sh seems perfectly legal to me.
