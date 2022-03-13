From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Sun, 13 Mar 2022 06:40:11 +0000
Message-ID: <162745.rc825395744@nixpkgs.nixlore.dev>
In-Reply-To: <162745.rc825394361@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.rc825394361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r825395744
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_protobuf/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_protobuf/default.nix
> @@ -13,7 +13,9 @@ buildDunePackage rec {
>      sha256 = "1dc1vxnkd0cnrgac5v3zbaj2lq1d2w8118mp1cmsdxylp06yz1sj";
>    };
>  
> -  buildInputs = [ cppo ppxlib ppx_deriving ];
> +  nativeBuildInputs = [ cppo ];
> +  buildInputs = [ ppxlib dune-configurator ];
> +  propagatedBuildInputs = [ ppx_deriving ];

Because it needs the runtime library in consuming packages.
