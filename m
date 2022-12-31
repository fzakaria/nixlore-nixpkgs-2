From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppxlib: use release tarballs instead of git repositories
Date: Sat, 31 Dec 2022 13:05:50 +0000
Message-ID: <208479.rc1059641722@nixpkgs.nixlore.dev>
In-Reply-To: <208479.patch.4b0d17a9296a@nixpkgs.nixlore.dev>
References: <208479@nixpkgs.nixlore.dev> <208479.patch.4b0d17a9296a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208479#discussion_r1059641722
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
> @@ -64,10 +68,8 @@ buildDunePackage rec {
>  
>    useDune2 = param.useDune2 or true;
>  
> -  src = fetchFromGitHub {
> -    owner = "ocaml-ppx";
> -    repo = pname;
> -    rev = version;
> +  src = fetchzip {

Using `fetchurl` sounds more appropriate in this case.
