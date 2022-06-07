From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Tue, 07 Jun 2022 10:55:32 +0000
Message-ID: <176694.rc891072581@nixpkgs.nixlore.dev>
In-Reply-To: <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev> <176694.patch.9ee10432a4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#discussion_r891072581
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -18,6 +18,7 @@
>  , CoreFoundation, Security, SystemConfiguration
>  , pkgsBuildTarget, pkgsBuildBuild
>  , makeRustPlatform
> +, fast_cross ? ((stdenv.buildPlatform == stdenv.hostPlatform) && (stdenv.hostPlatform != stdenv.targetPlatform))
>  }:

I think we use camelCase for options
