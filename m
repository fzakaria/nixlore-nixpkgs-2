From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Jupyter kernel: link extra paths and fix missing docs in sagemath jupyter
Date: Fri, 01 Jul 2022 18:02:49 +0000
Message-ID: <164048.rc912159378@nixpkgs.nixlore.dev>
In-Reply-To: <164048.rc912144964@nixpkgs.nixlore.dev>
References: <164048@nixpkgs.nixlore.dev> <164048.rc912144964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164048#discussion_r912159378
X-GitHub-Login: collares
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

I guess the reason is that, since Sage 9.6, `sagedoc` uses the `jupyter-kernel-specs` variable (https://github.com/NixOS/nixpkgs/blob/3614186dd69f949bc6a0daa6051fe0ade15a9cb9/pkgs/applications/science/math/sage/sagedoc.nix#L36). Sorry, I should have caught that.
