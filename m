From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: use patched xrdp sources when building xorgxrdp
Date: Sat, 16 Sep 2023 07:53:55 +0000
Message-ID: <250189.rc1327922740@nixpkgs.nixlore.dev>
In-Reply-To: <250189.patch.56d50b35b99e@nixpkgs.nixlore.dev>
References: <250189@nixpkgs.nixlore.dev> <250189.patch.56d50b35b99e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250189#discussion_r1327922740
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
> @@ -28,29 +41,20 @@ let
>  
>      preConfigure = "./bootstrap";
>  
> -    configureFlags = [ "XRDP_CFLAGS=-I${xrdp.src}/common"  ];
> +    configureFlags = [ "XRDP_CFLAGS=-I${patchedXrdpSrc}/common"  ];

Would `srcOnly xrdp` work?  That way it wouldn't be necessary to pull out `patchedXrdpSrc` into a let binding.
