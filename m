From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/common: add disableGdbPlugin option
Date: Thu, 23 Feb 2023 03:36:43 +0000
Message-ID: <216237.rc1115208583@nixpkgs.nixlore.dev>
In-Reply-To: <216237.rc1113973769@nixpkgs.nixlore.dev>
References: <216237@nixpkgs.nixlore.dev> <216237.rc1113973769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216237#discussion_r1115208583
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -26,6 +27,7 @@
>  , disableBootstrap ? stdenv.targetPlatform != stdenv.hostPlatform
>  }:
>  
> +assert disableGdbPlugin -> enablePlugin;

Dammit, that should be `!enablePlugin`.  Thank you for noticing.
