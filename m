From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:04:50 +0000
Message-ID: <126993.rc652836046@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652836046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mdk/default.nix b/pkgs/development/tools/mdk/default.nix
> @@ -1,9 +1,10 @@
> [...]
> -stdenv.mkDerivation {
> -  name = "gnu-mdk-1.3.0";
> +stdenv.mkDerivation rec {
> +  pname = "gnu-mdk";
> +  version = "1.3.0";
>    src = fetchurl {
> -    url = "https://ftp.gnu.org/gnu/mdk/v1.3.0/mdk-1.3.0.tar.gz";
> +    url = "https://ftp.gnu.org/gnu/mdk/v${version}/mdk-${version}.tar.gz";

This should be mirror:// style I think.
