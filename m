From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Sun, 20 Mar 2022 06:09:58 +0000
Message-ID: <162745.rc830564726@nixpkgs.nixlore.dev>
In-Reply-To: <162745.rc830481435@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.rc830481435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r830564726
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/angstrom-async/default.nix b/pkgs/development/ocaml-modules/angstrom-async/default.nix
> @@ -7,6 +7,7 @@ buildDunePackage rec {
>  
>    minimumOCamlVersion = "4.04.1";
>  
> +  buildInputs = [ dune-configurator ];

When I initially tested (almost) all packages it seemed  to be needed, retrying now it looks like I was wrong, reverted this and the `dune-configurator` additions.
