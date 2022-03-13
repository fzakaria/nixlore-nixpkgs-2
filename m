From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Sun, 13 Mar 2022 06:24:00 +0000
Message-ID: <162745.rc825394361@nixpkgs.nixlore.dev>
In-Reply-To: <162745.patch.72c617130523@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.patch.72c617130523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r825394361
X-GitHub-Login: vbgl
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

This looks wrong (why is this dependency propagated?).
