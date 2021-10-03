From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Update runtime dependencies
Date: Sun, 03 Oct 2021 12:32:32 +0000
Message-ID: <140270.rc720821860@nixpkgs.nixlore.dev>
In-Reply-To: <140270.rc720743385@nixpkgs.nixlore.dev>
References: <140270@nixpkgs.nixlore.dev> <140270.rc720743385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140270#discussion_r720821860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -66,9 +67,11 @@ in stdenvNoCC.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ perl curl gnumake git bison ];
> +  nativeBuildInputs = [ perl curl gnumake bison ];
>  
> -  buildInputs = [ gnat11 flex zlib ];
> +  buildInputs = [ flex gnat11 zlib ];
> +
> +  propagatedBuildInputs = [ git ncurses pkg-config python3Minimal ];

We don't propagate tools that are nice to have. This is only done if those packages are strictly required and the package is not useable without them.
