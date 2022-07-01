From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Jupyter kernel: link extra paths and fix missing docs in sagemath jupyter
Date: Fri, 01 Jul 2022 17:38:34 +0000
Message-ID: <164048.rc912144964@nixpkgs.nixlore.dev>
In-Reply-To: <164048.patch.9a409fc5028f@nixpkgs.nixlore.dev>
References: <164048@nixpkgs.nixlore.dev> <164048.patch.9a409fc5028f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164048#discussion_r912144964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
> @@ -46,7 +46,7 @@ let
>      # just one 16x16 logo is available
>      logo32 = "${sage-src}/src/doc/common/themes/sage/static/sageicon.png";
>      logo64 = "${sage-src}/src/doc/common/themes/sage/static/sageicon.png";
> -  };
> +  } // lib.optionalAttrs withDoc { extraPaths = { "doc" = "${sagedoc}/share/doc/sage/html/en"; }; };

I think this causes an infinite recursion 
https://gist.github.com/GrahamcOfBorg/1529229e850e1bf3c97219a4dd9e0b82
