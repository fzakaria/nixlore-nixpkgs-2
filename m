From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchMixDeps: sha256 -> hash
Date: Sun, 04 Jun 2023 21:50:04 +0000
Message-ID: <235733.rc1217181980@nixpkgs.nixlore.dev>
In-Reply-To: <235733.patch.76bb3ee33700@nixpkgs.nixlore.dev>
References: <235733@nixpkgs.nixlore.dev> <235733.patch.76bb3ee33700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235733#discussion_r1217181980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -13,6 +13,10 @@
>  , ...
>  }@attrs:
>  
> +let
> +  outputHash = if hash != "" then hash else lib.fakeSha256;
> +  outputHashAlgo = if hash != "" then null else "sha256";

This can be left out when hash is used.
