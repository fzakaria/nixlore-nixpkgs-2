From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apr: fix cross compile
Date: Wed, 24 Aug 2022 22:03:22 +0000
Message-ID: <188116.rc954337145@nixpkgs.nixlore.dev>
In-Reply-To: <188116.patch.16db6bc7e4e4@nixpkgs.nixlore.dev>
References: <188116@nixpkgs.nixlore.dev> <188116.patch.16db6bc7e4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188116#discussion_r954337145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/apr/default.nix b/pkgs/development/libraries/apr/default.nix
> @@ -44,8 +48,24 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) [
>      "ac_cv_file__dev_zero=yes"
> -    "ac_cv_func_setpgrp_void=0"
> -    "apr_cv_tcp_nodelay_with_cork=1"
> +    "ac_cv_func_setpgrp_void=yes"

We really should add a comment why we set all those options.
