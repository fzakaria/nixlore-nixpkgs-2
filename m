From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove unnecessary enableParallelBuilding when using cmake, meson, qmake
Date: Mon, 19 Jul 2021 20:50:56 +0000
Message-ID: <130638.rc672622305@nixpkgs.nixlore.dev>
In-Reply-To: <130638.r709967420@nixpkgs.nixlore.dev>
References: <130638@nixpkgs.nixlore.dev> <130638.r709967420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130638#discussion_r672622305
X-GitHub-Login: Mindavi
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

Does autoconf also build in parallel by default? Or is this a mistake?
