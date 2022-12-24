From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: refactor
Date: Sat, 24 Dec 2022 00:25:36 +0000
Message-ID: <206795.rc1056697799@nixpkgs.nixlore.dev>
In-Reply-To: <206795.patch.7b9adf4dee76@nixpkgs.nixlore.dev>
References: <206795@nixpkgs.nixlore.dev> <206795.patch.7b9adf4dee76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206795#discussion_r1056697799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
> @@ -22,43 +22,47 @@
>  , cmake
>  , nix
>  , samba
> +, buildPackages
>  }:
>  
> +let
> +  autoreconfHook = buildPackages.autoreconfHook269;

I don't think we need buildPackages at all when using autoreconfHook269 in nativeBuildInputs. It was just in top-level to not break due to the override.
