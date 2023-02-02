From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] Revert "libassuan: Use automatically detected libgpg-error"
Date: Thu, 02 Feb 2023 13:45:02 +0000
Message-ID: <214170.rc1094551325@nixpkgs.nixlore.dev>
In-Reply-To: <214170.patch.a26fc6a7299d@nixpkgs.nixlore.dev>
References: <214170@nixpkgs.nixlore.dev> <214170.patch.a26fc6a7299d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214170#discussion_r1094551325
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libassuan/default.nix b/pkgs/development/libraries/libassuan/default.nix
> @@ -13,7 +13,12 @@ stdenv.mkDerivation rec {
>    outputBin = "dev"; # libassuan-config
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
> -  buildInputs = [ npth gettext libgpg-error ];
> +  buildInputs = [ npth gettext ];
> +
> +  configureFlags = [
> +    # Required for cross-compilation.

Thanks For the comment!
