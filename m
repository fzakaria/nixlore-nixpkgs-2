From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.hack_parallel: disable for OCaml < 4.08 (broken)
Date: Thu, 20 Apr 2023 09:28:32 +0000
Message-ID: <225376.rc1172327754@nixpkgs.nixlore.dev>
In-Reply-To: <225376.patch.b920a01f9f8f@nixpkgs.nixlore.dev>
References: <225376@nixpkgs.nixlore.dev> <225376.patch.b920a01f9f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225376#discussion_r1172327754
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/1.8.x.nix b/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/1.8.x.nix
> @@ -8,7 +8,7 @@ buildDunePackage rec {
>     pname = "ocaml-migrate-parsetree";
>     version = "1.8.0";
>  
> -   useDune2 = lib.versionAtLeast ocaml.version "4.08";
> +   duneVersion = if lib.versionAtLeast ocaml.version "4.08" then "3" else "1";

@vbgl this seems to break coq-nix-toolbox for Coq 8.11 and 8.12 (using OCaml 4.10.2): https://github.com/coq-community/coq-nix-toolbox/actions/runs/4752181770/jobs/8442234540?pr=143
