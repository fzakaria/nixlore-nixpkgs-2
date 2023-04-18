From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] advi: use Dune 3
Date: Tue, 18 Apr 2023 17:37:05 +0000
Message-ID: <226802.rc1170371106@nixpkgs.nixlore.dev>
In-Reply-To: <226802.patch.beee26d5b498@nixpkgs.nixlore.dev>
References: <226802@nixpkgs.nixlore.dev> <226802.patch.beee26d5b498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226802#discussion_r1170371106
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/advi/default.nix b/pkgs/tools/typesetting/tex/advi/default.nix
> @@ -34,15 +34,21 @@ ocamlPackages.buildDunePackage rec {
> [...]
>      url = "http://advi.inria.fr/advi-${version}.tar.gz";
>      hash = "sha256-c0DQHlvdekJyXCxmR4+Ut/njtoCzmqX6hNazNv8PpBQ=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace ./Makefile \
> +      --replace "\$(DUNE) install \$(DUNEROOT) --display=short" \
> +      "\$(DUNE) install \$(DUNEROOT) --prefix $out --docdir $out/share/doc --mandir $out/share/man"

I see. I suppose we might as well split `$man` and `$doc` if it is that easy.

Ideally I'd like to try the binary before approving, but I am short on time right now – does advi display correctly?
