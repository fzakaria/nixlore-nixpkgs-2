From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: fix packagePaths issue
Date: Fri, 16 Jul 2021 02:01:49 +0000
Message-ID: <130319.rc670913926@nixpkgs.nixlore.dev>
In-Reply-To: <130319.patch.37d73021ee83@nixpkgs.nixlore.dev>
References: <130319@nixpkgs.nixlore.dev> <130319.patch.37d73021ee83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130319#discussion_r670913926
X-GitHub-Login: marsam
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

nitpick
```suggestion
      builtins.map (l: "$out/${name}/${l}-${version}") includedLibs;
```
