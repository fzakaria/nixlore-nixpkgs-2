From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission_4: fix darwin build
Date: Fri, 06 Oct 2023 10:51:10 +0000
Message-ID: <259361.rc1348565857@nixpkgs.nixlore.dev>
In-Reply-To: <259361.patch.f5cd0b91dc43@nixpkgs.nixlore.dev>
References: <259361@nixpkgs.nixlore.dev> <259361.patch.f5cd0b91dc43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259361#discussion_r1348565857
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -37,14 +37,17 @@
>  , apparmorRulesFromClosure
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  # Needs macOS >= 10.14.6
> +  stdenv' = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;

why not just use `darwin.apple_sdk_11_0.callPackage` in `all-packages.nix`?

iirc it's a noop on linux etc, anyways and that way, it can be more easily removed, once it becomes the default.
