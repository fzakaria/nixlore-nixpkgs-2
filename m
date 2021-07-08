From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: disable no-semantic-interposition on darwin
Date: Thu, 08 Jul 2021 17:48:35 +0000
Message-ID: <129669.rc666401782@nixpkgs.nixlore.dev>
In-Reply-To: <129669.rc666395075@nixpkgs.nixlore.dev>
References: <129669@nixpkgs.nixlore.dev> <129669.rc666395075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129669#discussion_r666401782
X-GitHub-Login: mweinelt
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

What it says right now is: not on clang. 

I left more details on the commit message, isn't that sufficient?
