From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php8*: disable PCRE2 JIT SEAlloc to avoid crashes
Date: Sat, 13 Aug 2022 19:47:01 +0000
Message-ID: <184634.rc945183488@nixpkgs.nixlore.dev>
In-Reply-To: <184634.patch.6dc3ef5e1a99@nixpkgs.nixlore.dev>
References: <184634@nixpkgs.nixlore.dev> <184634.patch.6dc3ef5e1a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184634#discussion_r945183488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14815,13 +14815,19 @@ with pkgs;
>    # Import PHP81 interpreter, extensions and packages
>    php81 = callPackage ../development/interpreters/php/8.1.nix {
>      stdenv = if stdenv.cc.isClang then llvmPackages.stdenv else stdenv;
> +    pcre2 = pcre2.override {
> +      withJitSealloc = false;

Please add a comment why this was disabled
