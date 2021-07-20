From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove unnecessary enableParallelBuilding when using cmake, meson, qmake
Date: Tue, 20 Jul 2021 03:32:07 +0000
Message-ID: <130638.rc672780684@nixpkgs.nixlore.dev>
In-Reply-To: <130638.rc672622305@nixpkgs.nixlore.dev>
References: <130638@nixpkgs.nixlore.dev> <130638.rc672622305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130638#discussion_r672780684
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -38,9 +38,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libdeflate ]; # TODO: move all propagatedBuildInputs to buildInputs.
>  
> -  enableParallelBuilding = true;
> -
> -  doCheck = true;
> +  doInstallCheck = true;

Ah, this must have been caused by my rebase from master to staging.
