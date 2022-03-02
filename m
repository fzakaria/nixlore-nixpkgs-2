From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.43.0 -> 1.47.0
Date: Wed, 02 Mar 2022 22:11:02 +0000
Message-ID: <162093.rc818145931@nixpkgs.nixlore.dev>
In-Reply-To: <162093.rc816787441@nixpkgs.nixlore.dev>
References: <162093@nixpkgs.nixlore.dev> <162093.rc816787441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162093#discussion_r818145931
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -1,65 +1,72 @@
> [...]
> -assert enableJemalloc -> jemalloc != null;
> +assert enableGetAssets -> enableApp == true && libxml2 != null;
> +assert enableHpack -> enableApp == true && jansson != null;
> +assert enableJemalloc -> enableApp == true && jemalloc != null;
>  assert enablePython -> python != null && cython != null && ncurses != null && setuptools != null;
> +assert enableTests -> cunit != null && tzdata != null;
>  
>  let inherit (lib) optional optionals optionalString; in

Changed for a consistent use of `lib.optionals` and lists.
