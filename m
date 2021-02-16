From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.uucp: 11.0.0 -> 13.0.0
Date: Tue, 16 Feb 2021 19:37:13 +0000
Message-ID: <113311.rc577085836@nixpkgs.nixlore.dev>
In-Reply-To: <113311.rc577071546@nixpkgs.nixlore.dev>
References: <113311@nixpkgs.nixlore.dev> <113311.rc577071546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113311#discussion_r577085836
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uucp/default.nix b/pkgs/development/ocaml-modules/uucp/default.nix
> @@ -1,30 +1,45 @@
> [...]
> +  '';
>  
>    inherit (topkg) installPhase;
>  
> +  inherit doCheck;
> +  checkPhase = ''
> +    runHook preCheck
> +    ocaml -I ${findlib}/lib/ocaml/${ocaml.version}/site-lib pkg/pkg.ml test

There are some comments in the source of the `topkg` derivation: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ocaml-modules/topkg/default.nix
