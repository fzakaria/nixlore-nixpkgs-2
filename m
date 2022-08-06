From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Sat, 06 Aug 2022 04:50:03 +0000
Message-ID: <183051.rc939483124@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc939343418@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc939343418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r939483124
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

Gotcha, yeah now that we will have darwin builds working soon (shout out to @uri-canva!), we can figure how to make this work after all
