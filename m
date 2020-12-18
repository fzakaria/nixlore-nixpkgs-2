From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.js_of_ocaml*: 3.7.0 -> 3.8.0
Date: Fri, 18 Dec 2020 23:37:10 +0000
Message-ID: <106343.rc546146831@nixpkgs.nixlore.dev>
In-Reply-To: <106343.rc546111978@nixpkgs.nixlore.dev>
References: <106343@nixpkgs.nixlore.dev> <106343.rc546111978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106343#discussion_r546146831
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix b/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
> @@ -1,28 +1,28 @@
> [...]
> -		sha256 = "0i0smhvsfx2ydmbyg5ai5cgqsfnng8rkcvys4i3fa55cw24aknrn";
> -	};
> +  src = fetchurl {
> +    url = "https://github.com/ocsigen/js_of_ocaml/releases/download/${version}/js_of_ocaml-${version}.tbz";
> +    sha256 = "069jyiayxcgwnips3adxb3d53mzd4rrq2783b9fgmsiyzm545lcy";
> +  };
>  
> -	nativeBuildInputs = [ ocaml findlib dune_2 cppo menhir ];

Nevermind what I wrote earlier, I wouldn't see why this made any difference or they would be required as `buildDunePackage` adds them to `buildInputs`. I think we don't support cross compiling for OCaml packages so this is no issue per se?!
