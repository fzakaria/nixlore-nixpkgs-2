From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satysfi: rewrite with buildDunePackage
Date: Sun, 22 Jan 2023 02:52:00 +0000
Message-ID: <212034.rc1083382560@nixpkgs.nixlore.dev>
In-Reply-To: <212034.patch.185ea78a2a0e@nixpkgs.nixlore.dev>
References: <212034@nixpkgs.nixlore.dev> <212034.patch.185ea78a2a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212034#discussion_r1083382560
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/satysfi/default.nix b/pkgs/tools/typesetting/satysfi/default.nix
> @@ -51,23 +52,24 @@ in
> [...]
> -    nativeBuildInputs = [ ruby dune_3 ];
> +    nativeBuildInputs = with ocamlPackages; [ menhir cppo ];
>  
>      buildInputs = [ camlpdf otfm yojson-with-position ] ++ (with ocamlPackages; [
> -      ocaml findlib menhir menhirLib
> -      batteries camlimages core_kernel ppx_deriving uutf omd cppo re
> +      menhirLib
> +      batteries camlimages core_kernel ppx_deriving uutf omd re

should I put `ppx_deriving` in `nativeBuildInputs` ?
