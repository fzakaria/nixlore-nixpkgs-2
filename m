From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.js_of_ocaml*: 3.7.0 -> 3.8.0
Date: Sat, 19 Dec 2020 13:47:04 +0000
Message-ID: <106343.rc546240325@nixpkgs.nixlore.dev>
In-Reply-To: <106343.rc546111978@nixpkgs.nixlore.dev>
References: <106343@nixpkgs.nixlore.dev> <106343.rc546111978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106343#discussion_r546240325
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

I see. I'd say it'd be simpler to address that in buildDunePackage for the whole of `ocamlPackages`.
