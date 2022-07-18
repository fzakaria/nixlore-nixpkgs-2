From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackage.odoc: 1.5.3 -> 2.1.1
Date: Mon, 18 Jul 2022 07:34:24 +0000
Message-ID: <181884.rc923044120@nixpkgs.nixlore.dev>
In-Reply-To: <181884.patch.d4b86aa95654@nixpkgs.nixlore.dev>
References: <181884@nixpkgs.nixlore.dev> <181884.patch.d4b86aa95654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181884#discussion_r923044120
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/odoc/default.nix b/pkgs/development/ocaml-modules/odoc/default.nix
> @@ -1,25 +1,35 @@
> [...]
> +  duneVersion = if lib.versionAtLeast ocaml.version "4.08" then "3" else "2";
>  
> -  buildInputs = [ astring cmdliner cppo fpath result tyxml ];
> +  buildInputs = [ astring cmdliner cppo fpath result tyxml odoc-parser fmt ];
>  
> -  checkInputs = [ alcotest markup yojson sexplib jq ];
> -  doCheck = lib.versionAtLeast ocaml.version "4.05";
> +  checkInputs = [ alcotest markup yojson sexplib jq ppx_expect bash ];

`alcotest` is no longer needed.
`sexplib0` seems enough.
