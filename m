From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost-build: fix darwin build
Date: Tue, 11 May 2021 17:43:49 +0000
Message-ID: <122581.rc630396215@nixpkgs.nixlore.dev>
In-Reply-To: <122581.rc630284381@nixpkgs.nixlore.dev>
References: <122581@nixpkgs.nixlore.dev> <122581.rc630284381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122581#discussion_r630396215
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
> @@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
>      sha256 = "1r4rwlq87ydmsdqrik4ly5iai796qalvw7603mridg2nwcbbnf54";
>    };
>  
> +  patches = [
> +    # Upstream defaults to gcc on darwin, but we use clang.
> +    ./darwin-default-toolset.patch
> +  ];

Did my best, but also skeptical, because it's a more significant change to make there: https://github.com/bfgroup/b2/pull/30
