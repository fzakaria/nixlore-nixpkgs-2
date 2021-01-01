From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par: fix static build
Date: Fri, 01 Jan 2021 11:06:53 +0000
Message-ID: <107961.rc550757685@nixpkgs.nixlore.dev>
In-Reply-To: <107961.rc550742954@nixpkgs.nixlore.dev>
References: <107961@nixpkgs.nixlore.dev> <107961.rc550742954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107961#discussion_r550757685
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/par/default.nix b/pkgs/tools/text/par/default.nix
> @@ -18,7 +18,11 @@ stdenv.mkDerivation {
> [...]
>    ];
>  
> -  buildPhase = ''make -f protoMakefile'';
> +  buildPhase = ''
> +    make -f protoMakefile \
> +      CC="${stdenv.cc.targetPrefix}cc -c" \
> +      LINK1=${stdenv.cc.targetPrefix}cc
> +  '';

Does not work for me due space inside of CC. -c gets interpreted as make(1) flag.
