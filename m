From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 0.90 -> 1.4.1
Date: Sat, 08 May 2021 20:11:30 +0000
Message-ID: <122234.rc628791444@nixpkgs.nixlore.dev>
In-Reply-To: <122234.patch.10e56ac1613a@nixpkgs.nixlore.dev>
References: <122234@nixpkgs.nixlore.dev> <122234.patch.10e56ac1613a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122234#discussion_r628791444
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

hmmm cc @FRidh 

How do you feel about this type of patching

I could see issues in the future if the filename changes... but those would also be issues with the current patching paradigm as well
