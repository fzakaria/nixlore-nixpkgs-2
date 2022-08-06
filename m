From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Sat, 06 Aug 2022 15:02:57 +0000
Message-ID: <183051.rc939539824@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc939351102@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc939351102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r939539824
X-GitHub-Login: mcwitt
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

I think it means that nsync in nixpkgs is not supported on darwin (darwin is not listed in platforms: https://github.com/NixOS/nixpkgs/blob/603db2cc147884acd25d0eb02cbf536e68c56bfb/pkgs/development/libraries/nsync/default.nix#L25-L27)

(This was taken from the tensorflow derivation.)
