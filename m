From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par: fix static build
Date: Tue, 12 Jan 2021 22:40:36 +0000
Message-ID: <107961.rc556144279@nixpkgs.nixlore.dev>
In-Reply-To: <107961.rc555801482@nixpkgs.nixlore.dev>
References: <107961@nixpkgs.nixlore.dev> <107961.rc555801482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107961#discussion_r556144279
X-GitHub-Login: KAction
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

Ok, force-pushed.
