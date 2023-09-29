From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix build with clang 16
Date: Fri, 29 Sep 2023 15:10:51 +0000
Message-ID: <253009.rc1341483667@nixpkgs.nixlore.dev>
In-Reply-To: <253009.patch.3cb5c1189fcb@nixpkgs.nixlore.dev>
References: <253009@nixpkgs.nixlore.dev> <253009.patch.3cb5c1189fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253009#discussion_r1341483667
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v16.nix b/pkgs/development/web/nodejs/v16.nix
> @@ -1,8 +1,20 @@
> -{ callPackage, openssl, python3, fetchpatch, enableNpm ? true }:
> +{ callPackage, lib, overrideCC, pkgs, buildPackages, openssl, python3, fetchpatch, enableNpm ? true }:
>  
>  let
> +  # Clang 16+ cannot build Node v14 due to -Wenum-constexpr-conversion errors.
> +  # Use an older version of clang with the current libc++ for compatibility (e.g., with icu).
> +  ensureCompatibleCC = packages:

Does the node infra have something like a `common.nix` where this would fit?
