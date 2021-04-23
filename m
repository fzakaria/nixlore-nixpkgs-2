From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Fri, 23 Apr 2021 20:15:22 +0000
Message-ID: <120249.rc619472886@nixpkgs.nixlore.dev>
In-Reply-To: <120249.patch.d725ac794286@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev> <120249.patch.d725ac794286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#discussion_r619472886
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -464,7 +464,12 @@ stdenv.mkDerivation ({
>    installPhase = ''
>      runHook preInstall
>  
> -    ${if !isLibrary then "${setupCommand} install" else ''
> +    ${if !isLibrary && buildTarget == "" then "${setupCommand} install"

@cdepillabout This line is what should preserve existing packages without rebuilds.
