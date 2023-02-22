From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 22 Feb 2023 07:49:12 +0000
Message-ID: <217585.rc1113946755@nixpkgs.nixlore.dev>
In-Reply-To: <217585.patch.cc541cb750a3@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.patch.cc541cb750a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1113946755
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -1,106 +1,9 @@
> [...]
> -stdenv.mkDerivation rec {
> -  pname = "tbb";
> -  version = "2020.3";
> +rec {
> +  tbb_2020_3 = callPackage ./2020_3.nix { };
>  
> -  outputs = [ "out" "dev" ];
> +  tbb_2021_8 = callPackage ./2021_8.nix { };

I suggest putting whole package definition here without an indirection. That way it will also be easier to review what changed for `default.nix` version.
