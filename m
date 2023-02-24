From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix implication order in assertion
Date: Fri, 24 Feb 2023 15:58:26 +0000
Message-ID: <217977.rc1117231085@nixpkgs.nixlore.dev>
In-Reply-To: <217977.patch.86a0e46ed468@nixpkgs.nixlore.dev>
References: <217977@nixpkgs.nixlore.dev> <217977.patch.86a0e46ed468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217977#discussion_r1117231085
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -27,7 +27,7 @@
>  , disableBootstrap ? stdenv.targetPlatform != stdenv.hostPlatform
>  }:
>  
> -assert disableGdbPlugin -> !enablePlugin;
> +assert !enablePlugins -> disableGdbPlugin;

I suggest leaving out renaming part and just update the assert for the same reasons as in https://github.com/NixOS/nixpkgs/pull/217978#pullrequestreview-1312721329
