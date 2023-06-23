From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex: fix cross compilation, set strictDeps
Date: Fri, 23 Jun 2023 09:18:35 +0000
Message-ID: <238915.rc1239585316@nixpkgs.nixlore.dev>
In-Reply-To: <238915.patch.31dcc4242749@nixpkgs.nixlore.dev>
References: <238915@nixpkgs.nixlore.dev> <238915.patch.31dcc4242749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238915#discussion_r1239585316
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/dex/default.nix b/pkgs/tools/X11/dex/default.nix
> @@ -11,14 +11,17 @@ stdenv.mkDerivation rec {
>      sha256 = "03aapcywnz4kl548cygpi25m8adwbmqlmwgxa66v4156ax9dqs86";
>    };
>  
> -  propagatedBuildInputs = [ python3 ];
> -  nativeBuildInputs = [ python3.pkgs.sphinx ];
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ python3Packages.sphinx ];

is just the binary used? if so then the toplevel `sphinx` should be used
