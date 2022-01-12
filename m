From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Wed, 12 Jan 2022 14:57:39 +0000
Message-ID: <140889.rc783153606@nixpkgs.nixlore.dev>
In-Reply-To: <140889.patch.cecbb55fb0e8@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.patch.cecbb55fb0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r783153606
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagelib.nix b/pkgs/applications/science/math/sage/sagelib.nix
> @@ -49,11 +50,24 @@
> [...]
>  , jupyter_core
> +, sage-setup
>  , libhomfly
>  , libbraiding
>  , gmpy2
>  , pplpy
>  , sqlite
> +, jupyter-client

Since Sage 9.3 or 9.4, sagelib is now a separate python package (in `build/pkgs/sagelib`) with  a `requirements.txt` file. Previously we were ignoring it, but I thought it would help when adapting to the Sage modularization project coming in Sage 9.6+ (https://trac.sagemath.org/ticket/29705).
