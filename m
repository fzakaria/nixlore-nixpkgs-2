From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoc: set revdate
Date: Wed, 03 Feb 2021 07:09:03 +0000
Message-ID: <111572.rc569176010@nixpkgs.nixlore.dev>
In-Reply-To: <111572.rc569153293@nixpkgs.nixlore.dev>
References: <111572@nixpkgs.nixlore.dev> <111572.rc569153293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111572#discussion_r569176010
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
> @@ -262,6 +262,7 @@ stdenv.mkDerivation rec {
>      patchShebangs .
>  
>      sed -i -e "s,/etc/vim,,g" Makefile.in
> +    sed -i -e "s,python3 a2x.py,python3 a2x.py -a revdate=01/01/1980,g" Makefile.in

@danieldk something like this? https://github.com/tomberek/nixpkgs/commit/fac4450a9d475a49375f89a8c4b2864f931f0da9

Note: noticed the `/etc/vim` replacement doesn't do anything.
