From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Thu, 05 May 2022 06:04:32 +0000
Message-ID: <162385.rc865577558@nixpkgs.nixlore.dev>
In-Reply-To: <162385.patch.f12b9ea461c3@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev> <162385.patch.f12b9ea461c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#discussion_r865577558
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -40,6 +40,10 @@ stdenv.mkDerivation ({
>  
>    nativeBuildInputs = [ ocaml Dune findlib ] ++ nativeBuildInputs;
>  
> +  buildInputs = buildInputs ++ (if doCheck then checkInputs else []);

If you drop this, what's the fallout? I'm also not keen on keeping this tbh
