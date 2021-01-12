From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par: fix static build
Date: Tue, 12 Jan 2021 14:17:32 +0000
Message-ID: <107961.rc555801482@nixpkgs.nixlore.dev>
In-Reply-To: <107961.patch.11033cbb6b88@nixpkgs.nixlore.dev>
References: <107961@nixpkgs.nixlore.dev> <107961.patch.11033cbb6b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107961#discussion_r555801482
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/par/default.nix b/pkgs/tools/text/par/default.nix
> @@ -18,7 +18,12 @@ stdenv.mkDerivation {
>      })
>    ];
>  
> -  buildPhase = ''make -f protoMakefile'';
> +  makefile = "protoMakefile";
> +  preBuild = ''
> +    makeFlagsArray=( CC="${stdenv.cc.targetPrefix}cc -c" \

This allows to still add stuff to makeFlagsArray in an override:

```suggestion
    makeFlagsArray+=( CC="${stdenv.cc.targetPrefix}cc -c" \
```
