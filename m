From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] Improve c-ares packaging
Date: Sat, 15 Oct 2022 02:18:47 +0000
Message-ID: <191135.rc996239139@nixpkgs.nixlore.dev>
In-Reply-To: <191135.rc995999582@nixpkgs.nixlore.dev>
References: <191135@nixpkgs.nixlore.dev> <191135.rc995999582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191135#discussion_r996239139
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18032,7 +18032,13 @@ with pkgs;
>  
>    bzrtp = callPackage ../development/libraries/bzrtp { };
>  
> -  c-ares = callPackage ../development/libraries/c-ares { };
> +  c-ares = callPackage ../development/libraries/c-ares {
> +    inherit (buildPackages) cmake;

yea, cmake should be getting added correctly as it's listed as a `nativeBuildInputs`. But i dont' see much harm in it either
