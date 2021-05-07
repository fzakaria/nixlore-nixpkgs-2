From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igraph: don't enable LTO on darwin
Date: Fri, 07 May 2021 18:56:41 +0000
Message-ID: <122058.rc628438299@nixpkgs.nixlore.dev>
In-Reply-To: <122058.rc628435100@nixpkgs.nixlore.dev>
References: <122058@nixpkgs.nixlore.dev> <122058.rc628435100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122058#discussion_r628438299
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/igraph/default.nix b/pkgs/development/libraries/igraph/default.nix
> @@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
>  
>    preCheck = ''
>      # needed to find libigraph.so
> -    export LD_LIBRARY_PATH="$PWD/src"
> +    export LD_LIBRARY_PATH="${lib.getLib blas}/lib:$PWD/src"

trying this now
