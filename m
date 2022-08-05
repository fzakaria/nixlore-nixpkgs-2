From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Fri, 05 Aug 2022 22:06:01 +0000
Message-ID: <183051.rc939343418@nixpkgs.nixlore.dev>
In-Reply-To: <183051.patch.6bff360532ce@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.patch.6bff360532ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r939343418
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -117,6 +123,8 @@ let
>      ] ++ lib.optionals cudaSupport [
>        cudatoolkit
>        cudnn
> +    ] ++ lib.optionals (!stdenv.isDarwin) [
> +      nsync
>      ];

I was under the impression that the Darwin build was being disabled until we get the macOS 10.14 SDKs?
