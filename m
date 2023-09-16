From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: use patched xrdp sources when building xorgxrdp
Date: Sat, 16 Sep 2023 08:41:05 +0000
Message-ID: <250189.rc1327933083@nixpkgs.nixlore.dev>
In-Reply-To: <250189.rc1327922740@nixpkgs.nixlore.dev>
References: <250189@nixpkgs.nixlore.dev> <250189.rc1327922740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250189#discussion_r1327933083
X-GitHub-Login: chvp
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

It results in infinite recursion, sadly. (The `postInstall` of the `srcOnly` derivation still refers to `xorgxrdp`.)
