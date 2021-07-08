From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: disable no-semantic-interposition on darwin
Date: Thu, 08 Jul 2021 20:48:06 +0000
Message-ID: <129669.rc666508280@nixpkgs.nixlore.dev>
In-Reply-To: <129669.rc666395075@nixpkgs.nixlore.dev>
References: <129669@nixpkgs.nixlore.dev> <129669.rc666395075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129669#discussion_r666508280
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -40,7 +40,7 @@
>  , static ? stdenv.hostPlatform.isStatic
>  , enableOptimizations ? false
>  # enableNoSemanticInterposition is a subset of the enableOptimizations flag that doesn't harm reproducibility.
> -, enableNoSemanticInterposition ? true
> +, enableNoSemanticInterposition ? !stdenv.cc.isClang

commit messages aren't as discoverable when looking at the expression.
