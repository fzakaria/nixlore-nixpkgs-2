From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Thu, 05 Aug 2021 10:17:34 +0000
Message-ID: <103560.rc683323442@nixpkgs.nixlore.dev>
In-Reply-To: <103560.rc675707057@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev> <103560.rc675707057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#discussion_r683323442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/update.sh b/pkgs/applications/editors/jupyter-kernels/clojupyter/update.sh
> @@ -0,0 +1,16 @@
> +#! /bin/sh
> +
> +### To update clj2nix
> +# $ nix-prefetch-github hlolli clj2nix
> +
> +nix-shell  --run "clj2nix deps.edn deps.nix" -E '
> +with import <nixpkgs> { };

It should use the current checkout because it is not guaranteed that the nixpkgs channel exists.
