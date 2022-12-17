From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Sat, 17 Dec 2022 09:48:00 +0000
Message-ID: <175649.rc1051376935@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc1051332320@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc1051332320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1051376935
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -473,6 +481,17 @@ else let
>                     else true);
>      };
>  
> +  checkedEnv =
> +    let
> +      overlappingNames = lib.intersectLists (lib.attrNames env) (lib.attrNames derivationArg);

We should probably use `builtins.attrNames (builtins.intersectAttrs env derivationArg)` instead.
