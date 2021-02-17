From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.uucp: 11.0.0 -> 13.0.0
Date: Wed, 17 Feb 2021 15:58:28 +0000
Message-ID: <113311.rc577732453@nixpkgs.nixlore.dev>
In-Reply-To: <113311.rc577384365@nixpkgs.nixlore.dev>
References: <113311@nixpkgs.nixlore.dev> <113311.rc577384365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113311#discussion_r577732453
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uucp/default.nix b/pkgs/development/ocaml-modules/uucp/default.nix
> @@ -1,30 +1,45 @@
> [...]
>    webpage = "https://erratique.ch/software/${pname}";
> +  minimumOCamlVersion = "4.03";
> +  doCheck = true;
>  in
>  
> -assert lib.versionAtLeast ocaml.version "4.01";
> +assert lib.assertMsg (lib.versionAtLeast ocaml.version minimumOCamlVersion)
> +  "${pname} needs at least OCaml ${minimumOCamlVersion}";

What about `nix-env -qaP -f ~/src/nix/nixpkgs -A ocaml-ng.ocamlPackages_4_02 > /dev/null`?
