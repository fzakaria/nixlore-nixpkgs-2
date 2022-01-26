From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_libvirt: fix build by bringing pre/post phases in
Date: Wed, 26 Jan 2022 10:13:54 +0000
Message-ID: <156825.rc792487367@nixpkgs.nixlore.dev>
In-Reply-To: <156825.rc792459632@nixpkgs.nixlore.dev>
References: <156825@nixpkgs.nixlore.dev> <156825.rc792459632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156825#discussion_r792487367
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix b/pkgs/development/ocaml-modules/ocaml-libvirt/default.nix
> @@ -19,9 +19,8 @@ stdenv.mkDerivation rec {
>  
>    createFindlibDestdir = true;
>  
> -  buildPhase = "make all opt CPPFLAGS=-Wno-error";
> -
> -  installPhase = "make install-opt";
> +  buildFlags = "all opt CPPFLAGS=-Wno-error";

Done.
