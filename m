From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.43.0 -> 1.47.0
Date: Tue, 01 Mar 2022 13:53:36 +0000
Message-ID: <162093.rc816787269@nixpkgs.nixlore.dev>
In-Reply-To: <162093.patch.32dbdc4388bf@nixpkgs.nixlore.dev>
References: <162093@nixpkgs.nixlore.dev> <162093.patch.32dbdc4388bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162093#discussion_r816787269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -1,65 +1,72 @@
> [...]
>  assert enableAsioLib -> boost != null;
> -assert enableGetAssets -> libxml2 != null;
> -assert enableJemalloc -> jemalloc != null;
> +assert enableGetAssets -> enableApp == true && libxml2 != null;
> +assert enableHpack -> enableApp == true && jansson != null;
> +assert enableJemalloc -> enableApp == true && jemalloc != null;
>  assert enablePython -> python != null && cython != null && ncurses != null && setuptools != null;
> +assert enableTests -> cunit != null && tzdata != null;

We don't need any of this when using callPackage.
