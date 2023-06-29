From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Thu, 29 Jun 2023 16:55:32 +0000
Message-ID: <240433.rc1246900987@nixpkgs.nixlore.dev>
In-Reply-To: <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1246900987
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -44,26 +68,39 @@ let
> [...]
> +        else clangRelease;
> +    in
> +    "${clangLib}/lib/clang/${clangVersion}/include";
> +
> +  commonPreHook = pkgs: lib.optionalString (pkgs.darwin.system_cmds != null) ''
> +    # Only use a response file on older systems with a small ARG_MAX (less than 1 MiB).
> +    export NIX_CC_USE_RESPONSE_FILE=$(( "$("${lib.getBin pkgs.darwin.system_cmds}/bin/getconf" ARG_MAX)" < 1048576 ))
> +    export NIX_LD_USE_RESPONSE_FILE=$NIX_CC_USER_RESPONSE_FILE

On the second line, is `$NIX_CC_USER_RESPONSE_FILE` a typo?
