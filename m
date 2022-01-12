From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Wed, 12 Jan 2022 15:01:11 +0000
Message-ID: <140889.rc783157197@nixpkgs.nixlore.dev>
In-Reply-To: <140889.patch.8ec9a32829f9@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.patch.8ec9a32829f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r783157197
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
> @@ -117,53 +117,18 @@ stdenv.mkDerivation rec {
> [...]
>        rev = "fc84f82f52b6f05f512cb359ec7c100f93cf8841";
>        sha256 = "sha256-bBbfdcnw/9LUOlY8rHJRbFJEdMXK4shosqTNaobTS1Q=";
>      })
> +
> +    # Upstream has not upgraded to linbox 1.7 yet because it conflicts with
> +    # pre-4.2.1p3 versions of Singular, but we don't have this problem.
> +    # https://trac.sagemath.org/ticket/32959
> +    ./patches/linbox-1.7-upgrade.patch

We only need a subset of the patches from the ticket, changing only a handful of lines, so I found it easier to just include the patch.
