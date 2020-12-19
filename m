From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.js_of_ocaml*: 3.7.0 -> 3.8.0
Date: Sat, 19 Dec 2020 22:03:13 +0000
Message-ID: <106343.rc546288658@nixpkgs.nixlore.dev>
In-Reply-To: <106343.rc546287988@nixpkgs.nixlore.dev>
References: <106343@nixpkgs.nixlore.dev> <106343.rc546287988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106343#discussion_r546288658
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/camlp4.nix b/pkgs/development/tools/ocaml/js_of_ocaml/camlp4.nix
> @@ -1,21 +1,19 @@
> [...]
> +    owner = "ocsigen";
> +    repo = "js_of_ocaml";
> +    rev = version;
> +    sha256 = "1v2hfq0ra9j07yz6pj6m03hrvgys4vmx0gclchv94yywpb2wc7ik";
> +  };
>  
> -	inherit (js_of_ocaml-compiler) installPhase meta;
> +  inherit (js_of_ocaml-compiler) meta useDune2;

I've rebased to remove the inheritance of `useDune2` which seems to fix things.
