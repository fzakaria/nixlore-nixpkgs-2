From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Thu, 05 May 2022 07:16:18 +0000
Message-ID: <162385.rc865614176@nixpkgs.nixlore.dev>
In-Reply-To: <162385.rc865577558@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev> <162385.rc865577558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#discussion_r865614176
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -40,6 +40,10 @@ stdenv.mkDerivation ({
>  
>    nativeBuildInputs = [ ocaml Dune findlib ] ++ nativeBuildInputs;
>  
> +  buildInputs = buildInputs ++ (if doCheck then checkInputs else []);

it breaks everything that uses a unit test library (ounit, alcotest...). I agree that such a hack is undesirable, so in my mind this is blocked on https://github.com/NixOS/nixpkgs/issues/161570
