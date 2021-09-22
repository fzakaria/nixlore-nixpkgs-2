From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalker: use system gmp to fix aarch64-darwin
Date: Wed, 22 Sep 2021 20:00:49 +0000
Message-ID: <138995.rc714267652@nixpkgs.nixlore.dev>
In-Reply-To: <138995.rc714267427@nixpkgs.nixlore.dev>
References: <138995@nixpkgs.nixlore.dev> <138995.rc714267427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138995#discussion_r714267652
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kalker/default.nix b/pkgs/tools/misc/kalker/default.nix
> @@ -16,14 +17,18 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "sha256-fBWnMlOLgwrOBPS2GIfOUDHQHcMMaU5r9JZVMbA+W58=";
>  
> -  nativeBuildInputs = [ m4 ];
> +  # https://gitlab.com/tspiteri/gmp-mpfr-sys/-/issues/20
> +  nativeBuildInputs = [ gcc ];

Not on Darwin. That's the reason for the link above it.
