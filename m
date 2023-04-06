From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Thu, 06 Apr 2023 20:36:25 +0000
Message-ID: <225044.rc1160237399@nixpkgs.nixlore.dev>
In-Reply-To: <225044.r1375539003@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev> <225044.r1375539003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#discussion_r1160237399
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/nonstd/default.nix b/pkgs/development/ocaml-modules/nonstd/default.nix
> @@ -11,8 +11,8 @@ buildDunePackage rec {
>      sha256 = "0ccjwcriwm8fv29ij1cnbc9win054kb6pfga3ygzdbjpjb778j46";
>    };
>  
> -  useDune2 = lib.versionAtLeast ocaml.version "4.12";
> -  postPatch = lib.optionalString useDune2 "dune upgrade";
> +  duneVersion = if lib.versionAtLeast ocaml.version "4.12" then "2" else "1";
> +  postPatch = lib.optionalString (duneVersion == "2") "dune upgrade";

Maybe additional cleanup. Why `dune upgrade` ?
