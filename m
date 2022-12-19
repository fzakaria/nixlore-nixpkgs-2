From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoprism: 221102-905925b4d -> 221118-e58fee0fb
Date: Mon, 19 Dec 2022 20:11:25 +0000
Message-ID: <204521.c1358238179@nixpkgs.nixlore.dev>
In-Reply-To: <204521@nixpkgs.nixlore.dev>
References: <204521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204521#issuecomment-1358238179
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I completely forgot to PR this, but a better solution would be to use `buildNpmPackage`, which puts all the dependencies in a FOD, making updates very quick in comparison to updating the nodePackages set, and reduces Nixpkgs code size:
> 
> ```diff
> diff --git a/pkgs/servers/photoprism/frontend.nix b/pkgs/servers/photoprism/frontend.nix
> index 0eb5731e222..9c03ccccb82 100644
> --- a/pkgs/servers/photoprism/frontend.nix
> +++ b/pkgs/servers/photoprism/frontend.nix
> @@ -1,39 +1,20 @@
> -{ lib, nodePackages, nodejs-14_x, stdenv, src, version, ... }:
> +{ lib, buildNpmPackage, src, version }:
>  
> -let
> -  nodeDependencies = nodePackages.photoprism-frontend.override {
> -    inherit version;
> -    name = "photoprism-frontend-dependencies";
> -
> -    # Workaround for lack of sourceRoot option in buildNodePackage.
> -    src = "${src}/frontend";
> -
> -    meta.broken = false;
> -  };
> -in
> -stdenv.mkDerivation {
> +buildNpmPackage {
>    inherit src version;
>    pname = "photoprism-frontend";
>  
> -  buildInputs = [ nodejs-14_x ];
> -
> -  buildPhase = ''
> -    runHook preBuild
> -
> -    pushd frontend
> -    ln -s ${nodeDependencies}/lib/node_modules/photoprism/node_modules ./node_modules
> -    export PATH="${nodeDependencies}/lib/node_modules/photoprism/node_modules/.bin:$PATH"
> -    NODE_ENV=production npm run build
> -    popd
> -
> -    runHook postBuild
> +  postPatch = ''
> +    cd frontend
>    '';
>  
> +  npmDepsHash = lib.fakeHash;
> +
>    installPhase = ''
>      runHook preInstall
>  
>      mkdir $out
> -    cp -r assets $out/
> +    cp -r ../assets $out/
>  
>      runHook postInstall
>    '';
> ```

Awesome! Applied the patch to my source tree, adjusted the hashDeps and it works flawlessly. The only question that remain from my point of view would be if we should commit this to another PR or use this PR instead? Guess it would be cleaner to use a different PR for that purpose. Would you mind creating that PR? I could issue a PR too if you would like me to.
