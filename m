From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] smesh, pythonPackages.{pythonocc-core,cadquery}: Fix building on darwin
Date: Mon, 28 Dec 2020 15:59:53 +0000
Message-ID: <107806.rc549397997@nixpkgs.nixlore.dev>
In-Reply-To: <107806.patch.c954a74711c5@nixpkgs.nixlore.dev>
References: <107806@nixpkgs.nixlore.dev> <107806.patch.c954a74711c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107806#discussion_r549397997
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
> @@ -12,11 +13,17 @@ stdenv.mkDerivation rec {
>      sha256 = "1jk4y7f75z9lyawffpfkr50qw5452xzi1imcdlw9pdvf4i0y86k3";
>    };
>  
> -  nativeBuildInputs = [ cmake swig ninja ];
> +  postPatch = ''

should probably limit how many rebuilds this causes
```suggestion
  postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
```
