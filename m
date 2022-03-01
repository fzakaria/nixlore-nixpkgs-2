From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.43.0 -> 1.47.0
Date: Tue, 01 Mar 2022 22:53:33 +0000
Message-ID: <162093.rc817208441@nixpkgs.nixlore.dev>
In-Reply-To: <162093.rc816787269@nixpkgs.nixlore.dev>
References: <162093@nixpkgs.nixlore.dev> <162093.rc816787269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162093#discussion_r817208441
X-GitHub-Login: c0bw3b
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

It's useful to prevent invalid combinations. Like `enableJemalloc = true` when `enableApp = false` anyway.
