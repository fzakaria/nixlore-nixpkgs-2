From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par: fix static build
Date: Wed, 30 Dec 2020 12:43:40 +0000
Message-ID: <107961.rc550182202@nixpkgs.nixlore.dev>
In-Reply-To: <107961.patch.11033cbb6b88@nixpkgs.nixlore.dev>
References: <107961@nixpkgs.nixlore.dev> <107961.patch.11033cbb6b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107961#discussion_r550182202
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/par/default.nix b/pkgs/tools/text/par/default.nix
> @@ -18,7 +22,7 @@ stdenv.mkDerivation {
>      })
>    ];
>  
> -  buildPhase = ''make -f protoMakefile'';
> +  buildPhase = ''make -f protoMakefile CC="${cc} -c" LINK1=${cc}'';

targetPrefix should be empty for non-cross builds.

```suggestion
  buildPhase = ''make -f protoMakefile CC="${stdenv.cc.targetPrefix}cc -c" LINK1=${stdenv.cc.targetPrefix}cc'';
```
