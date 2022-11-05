From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: migrate to wxGTK32
Date: Sat, 05 Nov 2022 05:13:33 +0000
Message-ID: <199623.rc1014573860@nixpkgs.nixlore.dev>
In-Reply-To: <199623.r1169325276@nixpkgs.nixlore.dev>
References: <199623@nixpkgs.nixlore.dev> <199623.r1169325276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199623#discussion_r1014573860
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -165,6 +173,14 @@ stdenv.mkDerivation rec {
>    ++ optional (debug) valgrind
>    ;
>  
> +  postInstall = optionalString stdenv.isDarwin ''

i don't fully understand what's being done here
but the general idea with the kicad package is that kicad.base provides just the build artifacts, which are then wrapped in the kicad package
