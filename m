From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoc: set revdate
Date: Wed, 03 Feb 2021 06:07:16 +0000
Message-ID: <111572.rc569153293@nixpkgs.nixlore.dev>
In-Reply-To: <111572.patch.fb6c18938b88@nixpkgs.nixlore.dev>
References: <111572@nixpkgs.nixlore.dev> <111572.patch.fb6c18938b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111572#discussion_r569153293
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -262,6 +262,7 @@ stdenv.mkDerivation rec {
>      patchShebangs .
>  
>      sed -i -e "s,/etc/vim,,g" Makefile.in
> +    sed -i -e "s,python3 a2x.py,python3 a2x.py -a revdate=01/01/1980,g" Makefile.in

Looks ok to me in principle, but it seems that this will break in the next release:

https://github.com/asciidoc/asciidoc-py3/blob/e76294bc6b1fe878a2ed5d5d4816385d600574da/Makefile.in#L131

Maybe it's worthwhile using `substituteInPlace` here, since it will give a warning when the substitution does not make any changes? Since we know that this has be changed in the next release, maybe it's also a good to put a comment in the `src` attribute warning about this?
