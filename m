From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.33.3 -> 1.34.0
Date: Fri, 26 May 2023 08:56:49 +0000
Message-ID: <233989.rc1206455719@nixpkgs.nixlore.dev>
In-Reply-To: <233989.rc1206357868@nixpkgs.nixlore.dev>
References: <233989@nixpkgs.nixlore.dev> <233989.rc1206357868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233989#discussion_r1206455719
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -12,23 +13,18 @@
> [...]
> -    # upstream uses lld on aarch64-darwin for faster builds
> -    # within nix lld looks for CoreFoundation rather than CoreFoundation.tbd and fails
> -    substituteInPlace .cargo/config.toml --replace '"-C", "link-arg=-fuse-ld=lld"' ""
> -  '';
> -
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [ installShellFiles ] ++
> +    lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [ rustc.llvmPackages.lld ];

I try to use lld like upstream every so often to see if its working within nixpkgs. I use ofborg to test it as I dont have an aarch64 machine.

This PR does drop TCC though which r-ryantm update doesnt
