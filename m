From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/common: add disableGdbPlugin option
Date: Wed, 22 Feb 2023 08:18:56 +0000
Message-ID: <216237.rc1113973769@nixpkgs.nixlore.dev>
In-Reply-To: <216237.patch.24b07fc9e521@nixpkgs.nixlore.dev>
References: <216237@nixpkgs.nixlore.dev> <216237.patch.24b07fc9e521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216237#discussion_r1113973769
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -26,6 +27,7 @@
>  , disableBootstrap ? stdenv.targetPlatform != stdenv.hostPlatform
>  }:
>  
> +assert disableGdbPlugin -> enablePlugin;

Worth removing added assert? It should be fine to disable both.
