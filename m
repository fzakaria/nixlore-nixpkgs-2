From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Tue, 28 Mar 2023 21:10:53 +0000
Message-ID: <222524.rc1151155981@nixpkgs.nixlore.dev>
In-Reply-To: <222524.rc1151128482@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev> <222524.rc1151128482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#discussion_r1151155981
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/nonstd/default.nix b/pkgs/development/ocaml-modules/nonstd/default.nix
> @@ -11,8 +11,12 @@ buildDunePackage rec {
>      sha256 = "0ccjwcriwm8fv29ij1cnbc9win054kb6pfga3ygzdbjpjb778j46";
>    };
>  
> -  useDune2 = lib.versionAtLeast ocaml.version "4.12";
> -  postPatch = lib.optionalString useDune2 "dune upgrade";
> +  duneVersion = if lib.versionAtLeast ocaml.version "4.12" then "3" else "1";
> +  # patch to build with dune instead of jbuild
> +  patches = fetchpatch {

> Can we include the patch locally in nonstd/?

At nixpkgs is preferable to use fetchpatch instead of including patches directly. Same with lock files.
Storing and replacing a hash is leaner than a possibly huge file. Files increase repository size, particularly for unused packages.
