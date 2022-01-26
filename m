From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_libvirt: fix build by bringing pre/post phases in
Date: Wed, 26 Jan 2022 09:41:25 +0000
Message-ID: <156825.rc792459632@nixpkgs.nixlore.dev>
In-Reply-To: <156825.patch.c4c34970f26b@nixpkgs.nixlore.dev>
References: <156825@nixpkgs.nixlore.dev> <156825.patch.c4c34970f26b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156825#discussion_r792459632
X-GitHub-Login: sternenseemann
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

Let's make this a list while we're at it?!
