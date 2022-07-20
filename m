From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.textx: Fix build
Date: Wed, 20 Jul 2022 16:27:34 +0000
Message-ID: <182012.rc925820565@nixpkgs.nixlore.dev>
In-Reply-To: <182012.patch.ebaef7867a55@nixpkgs.nixlore.dev>
References: <182012@nixpkgs.nixlore.dev> <182012.patch.ebaef7867a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182012#discussion_r925820565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
> @@ -53,7 +53,7 @@ let
>  
>      postInstall = ''
>        # FileNotFoundError: [Errno 2] No such file or directory: '$out/lib/python3.10/site-packages/textx/textx.tx
> -      cp "$src/textx/textx.tx" "$out/${python3.sitePackages}/${pname}/"
> +      cp "$src/textx/textx.tx" "$out/lib/${python.libPrefix}/site-packages/${pname}/"

This should be python.sitePackages. Going to change that myself.
