From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Fri, 05 Aug 2022 22:07:58 +0000
Message-ID: <183051.rc939351102@nixpkgs.nixlore.dev>
In-Reply-To: <183051.patch.6bff360532ce@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.patch.6bff360532ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r939351102
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -197,7 +203,9 @@ let
>        "typing_extensions_archive"
>        "wrapt"
>        "zlib"
> -    ];
> +    ] ++ lib.optionals (!stdenv.isDarwin) [
> +      "nsync" # fails to build on darwin

Does this mean that the package fails to build on darwin entirely, or that it fails to build without this particular line of code? Or does it mean that the vendored version of nsync fails to build?
