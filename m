From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: 3.5 -> 3.6-DEV2107
Date: Sat, 01 May 2021 09:21:59 +0000
Message-ID: <121373.rc624473274@nixpkgs.nixlore.dev>
In-Reply-To: <121373.patch.b1fdeba5408f@nixpkgs.nixlore.dev>
References: <121373@nixpkgs.nixlore.dev> <121373.patch.b1fdeba5408f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121373#discussion_r624473274
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/golden-cheetah/default.nix b/pkgs/applications/misc/golden-cheetah/default.nix
> @@ -40,7 +40,7 @@ in mkDerivation rec {
>      })
>    ];
>  
> -  NIX_LDFLAGS = "-lz";
> +  NIX_LDFLAGS = "-lz -lgsl -lblas";
>  
>    qtWrapperArgs = [ "--set LD_LIBRARY_PATH ${zlib.out}/lib" ];

```suggestion
  qtWrapperArgs = [ "--prefix LD_LIBRARY_PATH ${zlib.out}/lib" ];
```
