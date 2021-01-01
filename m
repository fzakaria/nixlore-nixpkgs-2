From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par: fix static build
Date: Fri, 01 Jan 2021 07:47:56 +0000
Message-ID: <107961.rc550742954@nixpkgs.nixlore.dev>
In-Reply-To: <107961.patch.11033cbb6b88@nixpkgs.nixlore.dev>
References: <107961@nixpkgs.nixlore.dev> <107961.patch.11033cbb6b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107961#discussion_r550742954
X-GitHub-Login: Mic92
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

I did not saw this earlier, but should it not be feasible to just use `makeFlags` here?
 
```
makeFlags = [ 
  "-f" "protoMakefile"
  "CC=${stdenv.cc.targetPrefix}cc -c"
  "LINK1=${stdenv.cc.targetPrefix}cc"
];
```

This would be a bit nicer since it is available in `nix-shell` i.e. `eval make $makeFlags`
and it make things like `enableParallelBuilding` work.
