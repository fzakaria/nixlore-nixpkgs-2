From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vte: fix cross
Date: Thu, 28 Jul 2022 13:39:43 +0000
Message-ID: <183278.rc932232376@nixpkgs.nixlore.dev>
In-Reply-To: <183278.rc932227135@nixpkgs.nixlore.dev>
References: <183278@nixpkgs.nixlore.dev> <183278.rc932227135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183278#discussion_r932232376
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21537,8 +21537,16 @@ with pkgs;
> [...]
>  
>    vte = callPackage ../development/libraries/vte {
> -    # Needs GCC ≥10 but aarch64 defaults to GCC 9.
> -    stdenv = clangStdenv;
> +    stdenv =
> +      if stdenv.cc.isGNU && lib.versionOlder stdenv.cc.version "10" then
> +        if stdenv.hostPlatform == stdenv.buildPlatform then
> +          # Native builds on aarch64 fail with linker errors if GCC ≥10 is used.

No, it's the same linker errors you got when you tried with GCC 11.
