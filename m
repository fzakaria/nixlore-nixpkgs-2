From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: use stdenv libc++ on Darwin
Date: Fri, 04 Aug 2023 22:00:08 +0000
Message-ID: <245641.rc1284875909@nixpkgs.nixlore.dev>
In-Reply-To: <245641.patch.efdf4e9d1f05@nixpkgs.nixlore.dev>
References: <245641@nixpkgs.nixlore.dev> <245641.patch.efdf4e9d1f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245641#discussion_r1284875909
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -27,6 +32,15 @@ let
>          llvmPackages_15.clang.override rec {
>            libc = apple_sdk.Libsystem;
>            bintools = pkgs.bintools.override { inherit libc; };
> +          # Ensure that Swift’s internal clang is using the same libc++ and libc++abi
> +          # used by the default Darwin stdenv.

Can we expand this comment briefly to add what goes wrong if we don't do this?
