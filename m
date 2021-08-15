From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: fix cross-compilation
Date: Sun, 15 Aug 2021 08:37:18 +0000
Message-ID: <134109.rc689053655@nixpkgs.nixlore.dev>
In-Reply-To: <134109.patch.909558eb27b4@nixpkgs.nixlore.dev>
References: <134109@nixpkgs.nixlore.dev> <134109.patch.909558eb27b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134109#discussion_r689053655
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpg-error/default.nix b/pkgs/development/libraries/libgpg-error/default.nix
> @@ -24,6 +25,15 @@ in stdenv.mkDerivation (rec {
>      sha256 = "sha256-/AfnD2xhX4xPWQqON6m43S4soelAj45gRZxnRSuSXiM=";
>    };
>  
> +  patches = lib.optionals (with stdenv; buildPlatform != hostPlatform) [

would you make a follow up pr for staging to make it unconditionally?
