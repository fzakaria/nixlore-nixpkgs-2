From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: wrap with ld-wrapper
Date: Tue, 16 Aug 2022 21:25:09 +0000
Message-ID: <172452.rc947262989@nixpkgs.nixlore.dev>
In-Reply-To: <172452.rc946159775@nixpkgs.nixlore.dev>
References: <172452@nixpkgs.nixlore.dev> <172452.rc946159775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172452#discussion_r947262989
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -30,6 +31,35 @@ stdenv.mkDerivation rec {
>    LTO = 1;
>    makeFlags = [ "PREFIX=${placeholder "out"}" ];
>  
> +  suffixSalt = lib.replaceStrings ["-" "."] ["_" "_"] stdenv.targetPlatform.config;
> +  wrapperName = "MOLD_WRAPPER";
> +  coreutils_bin = lib.getBin coreutils;

They are referenced in templates that get instantiated with the calls to `substituteAll` below. We could just `export` them right in the postInstall script, but defining them in nix code reduces volatility.

i'll add a comment.
