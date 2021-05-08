From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 0.90 -> 1.4.1
Date: Sat, 08 May 2021 20:14:49 +0000
Message-ID: <122234.rc628791738@nixpkgs.nixlore.dev>
In-Reply-To: <122234.rc628791444@nixpkgs.nixlore.dev>
References: <122234@nixpkgs.nixlore.dev> <122234.rc628791444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122234#discussion_r628791738
X-GitHub-Login: rmcgibbo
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

The prior patch file stopped working when I updated to 1.4.1, and it basically just removed this entire file anyways: https://github.com/dmlc/xgboost/blob/master/python-package/xgboost/libpath.py#L14-L65. I figured this was easier for future maintainers than creating a new patch file.
