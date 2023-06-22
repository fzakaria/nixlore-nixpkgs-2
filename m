From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gr-framework: init at 0.72.9
Date: Thu, 22 Jun 2023 10:40:42 +0000
Message-ID: <238469.rc1238342613@nixpkgs.nixlore.dev>
In-Reply-To: <238469.rc1237333643@nixpkgs.nixlore.dev>
References: <238469@nixpkgs.nixlore.dev> <238469.rc1237333643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238469#discussion_r1238342613
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20780,6 +20780,10 @@ with pkgs;
>  
>    ghcid = haskellPackages.ghcid.bin;
>  
> +  gr-framework = libsForQt5.callPackage ../development/libraries/gr-framework {
> +    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;

This doesn't work as `rewrite-tbd` is Darwin specific:

https://github.com/NixOS/nixpkgs/blob/13c9bc70606f9544ed21501cf1d5384c1731b77c/pkgs/os-specific/darwin/rewrite-tbd/default.nix#L28
