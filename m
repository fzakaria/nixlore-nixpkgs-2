From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: allow overriding source with hadrian
Date: Mon, 17 Apr 2023 01:11:21 +0000
Message-ID: <226200.rc1168076475@nixpkgs.nixlore.dev>
In-Reply-To: <226200.rc1167799838@nixpkgs.nixlore.dev>
References: <226200@nixpkgs.nixlore.dev> <226200.rc1167799838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226200#discussion_r1168076475
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -161,13 +175,7 @@
> [...]
> -  src = (if rev != null then fetchgit else fetchurl) ({
> -    inherit url sha256;
> -  } // lib.optionalAttrs (rev != null) {
> -    inherit rev;
> -  });
> -
> -  inherit (stdenv) buildPlatform hostPlatform targetPlatform;
> +  inherit (stdenv) hostPlatform targetPlatform;

Why? `buildPlatform` isn't used for anything in this file.
