From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shellFor: Work around hoogle generation failure
Date: Wed, 16 Jun 2021 04:02:23 +0000
Message-ID: <127028.rc652332806@nixpkgs.nixlore.dev>
In-Reply-To: <127028.patch.d8daa7af7383@nixpkgs.nixlore.dev>
References: <127028@nixpkgs.nixlore.dev> <127028.patch.d8daa7af7383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127028#discussion_r652332806
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hoogle.nix b/pkgs/development/haskell-modules/hoogle.nix
> @@ -63,10 +63,11 @@ buildPackages.stdenv.mkDerivation {
>    passAsFile = ["buildCommand"];
>  
>    buildCommand = ''
> -    ${lib.optionalString (packages != [] -> docPackages == [])
> +    ${let packages' = lib.filter (p: p != null) packages;

Could you add a comment here (maybe linking to the issue in question) that explains why we are explicitly filtering out `null`?
