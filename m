From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faiss: init at 1.7.2
Date: Thu, 28 Jul 2022 20:08:48 +0000
Message-ID: <168197.rc932626214@nixpkgs.nixlore.dev>
In-Reply-To: <168197.rc846874754@nixpkgs.nixlore.dev>
References: <168197@nixpkgs.nixlore.dev> <168197.rc846874754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168197#discussion_r932626214
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "A library for efficient similarity search and clustering of dense vectors by Facebook Research";
> +    homepage = "https://github.com/facebookresearch/faiss";
> +    license = licenses.mit;
> +    platforms = platforms.unix; # Never tested windows

I guess what @samuela means is that Windows isn't in the platforms scope in NixOS. The platform part is only relevant for building on darwin and linux including the different linux architectures. So it is safe to remove the comment.
