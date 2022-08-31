From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: enable building doctool
Date: Wed, 31 Aug 2022 03:47:57 +0000
Message-ID: <189054.rc959136735@nixpkgs.nixlore.dev>
In-Reply-To: <189054.patch.a42926f2fe61@nixpkgs.nixlore.dev>
References: <189054@nixpkgs.nixlore.dev> <189054.patch.a42926f2fe61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189054#discussion_r959136735
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -27,6 +27,12 @@
>  # it may be worth thinking about using multiple derivation outputs
>  # In that case its about 6MB which could be separated
>  
> +let
> +  python = python3.withPackages (pp: [

If this is a build time dep then use python3.pythonForBuild
