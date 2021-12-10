From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.serapi: init at 8.14.0+0.14.0 for Coq 8.14 & OCaml < 4.12
Date: Fri, 10 Dec 2021 08:49:21 +0000
Message-ID: <148775.rc766482712@nixpkgs.nixlore.dev>
In-Reply-To: <148775.rc766122855@nixpkgs.nixlore.dev>
References: <148775@nixpkgs.nixlore.dev> <148775.rc766122855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148775#discussion_r766482712
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/serapi/default.nix b/pkgs/development/coq-modules/serapi/default.nix
> @@ -27,7 +28,11 @@ in
>    pname = "serapi";
>    inherit version release;
>  
> -  defaultVersion =  with versions; switch coq.version [
> +  defaultVersion =  with versions;
> +    if isEq "8.14" coq.version && isLt "4.12" coq.ocamlPackages.ocaml.version
> +    then "8.14.0+0.14.0"
> +    else

Looks better indeed
