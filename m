From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openjdk/openjfx: bumps
Date: Thu, 08 Dec 2022 19:51:04 +0000
Message-ID: <205169.rc1043760647@nixpkgs.nixlore.dev>
In-Reply-To: <205169.patch.9e5e9c57bb89@nixpkgs.nixlore.dev>
References: <205169@nixpkgs.nixlore.dev> <205169.patch.9e5e9c57bb89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205169#discussion_r1043760647
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
> @@ -74,18 +64,15 @@ let
> [...]
>  
>  in makePackage {
>    pname = "openjfx-modular-sdk";
>  
>    gradleProperties = ''
>      COMPILE_MEDIA = true
> -    COMPILE_WEBKIT = true
> +    COMPILE_WEBKIT = false

Causing build failures, and this also aligns with our `openjfx17` version that we also compile without WebKit already.
