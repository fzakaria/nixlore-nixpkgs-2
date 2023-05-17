From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix evaluation of i686-linux
Date: Wed, 17 May 2023 14:00:30 +0000
Message-ID: <232259.rc1196572069@nixpkgs.nixlore.dev>
In-Reply-To: <232259.patch.3e07c5f92bc2@nixpkgs.nixlore.dev>
References: <232259@nixpkgs.nixlore.dev> <232259.patch.3e07c5f92bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232259#discussion_r1196572069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
> @@ -23,8 +23,7 @@ let
>    update = "362";
>    build = "ga";
>  
> -  # when building a headless jdk, also bootstrap it with a headless jdk
> -  openjdk-bootstrap = openjdk8-bootstrap.override { gtkSupport = !headless; };
> +  openjdk-bootstrap = openjdk8-bootstrap;

and this because those two are the only ones that depend on some downloaded openjdk defined in bootstrap.nix which does not support the gtkSupport flag
