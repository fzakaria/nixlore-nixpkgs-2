From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: fix build on aarch64-darwin
Date: Sun, 18 Dec 2022 17:28:20 +0000
Message-ID: <206725.rc1051639134@nixpkgs.nixlore.dev>
In-Reply-To: <206725.patch.da56c131984f@nixpkgs.nixlore.dev>
References: <206725@nixpkgs.nixlore.dev> <206725.patch.da56c131984f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206725#discussion_r1051639134
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
> @@ -84,7 +82,10 @@ let
>        "*XMLRPC*"
>      ];
>      enableOptimizations = false;
> -  };
> +  } // lib.optionalAttrs (!(stdenv.isAarch64 && stdenv.isDarwin)) {

I think we can have it as non-conditional, it is not like adding them will increase the derivation size too much.
