From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: fix packagePaths issue
Date: Fri, 16 Jul 2021 02:50:29 +0000
Message-ID: <130319.rc670928177@nixpkgs.nixlore.dev>
In-Reply-To: <130319.rc670913926@nixpkgs.nixlore.dev>
References: <130319@nixpkgs.nixlore.dev> <130319.rc670913926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130319#discussion_r670928177
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -48,7 +48,8 @@ stdenv.mkDerivation rec {
>    postInstall = let
>      includedLibs = [ "base" "contrib" "network" "prelude" ];
>      name = "${pname}-${version}";
> -    packagePaths = builtins.map (l: "$out/${name}/" + l) includedLibs;
> +    packagePaths =
> +      builtins.map (l: "$out/${name}/" + l + "-${version}") includedLibs;

Yes, this is way better. Amended thanks for your review.
