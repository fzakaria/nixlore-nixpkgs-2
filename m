From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 0.90 -> 1.4.1
Date: Sat, 08 May 2021 20:35:06 +0000
Message-ID: <122234.rc628793606@nixpkgs.nixlore.dev>
In-Reply-To: <122234.rc628791444@nixpkgs.nixlore.dev>
References: <122234@nixpkgs.nixlore.dev> <122234.rc628791444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122234#discussion_r628793606
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xgboost/default.nix b/pkgs/development/python-modules/xgboost/default.nix
> @@ -10,28 +10,52 @@
> [...]
>  
> -  postPatch = "cd python-package";
> +  # Override existing logic for locating libxgboost.so which is not appropriate for Nix
> +  prePatch = let
> +    libPath = "${xgboost}/lib/libxgboost${stdenv.hostPlatform.extensions.sharedLibrary}";
> +  in ''
> +    echo 'find_lib_path = lambda: ["${libPath}"]' > python-package/xgboost/libpath.py
> +  '';

Yea, I can see the merits and appeal of doing it this way. But fridh has much more historical context, and would like his opinion; if he's okay with it, I think we can move forward.
