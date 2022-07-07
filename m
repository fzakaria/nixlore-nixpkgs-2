From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 07 Jul 2022 20:42:20 +0000
Message-ID: <177538.rc916265232@nixpkgs.nixlore.dev>
In-Reply-To: <177538.rc916181193@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.rc916181193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r916265232
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrapper.nix b/pkgs/development/libraries/gobject-introspection/wrapper.nix
> @@ -7,9 +7,13 @@
>  
>  # to build, run
>  # `nix build ".#pkgsCross.aarch64-multiplatform.buildPackages.gobject-introspection"`
> -gobject-introspection-unwrapped.overrideAttrs (_previousAttrs: {
> +gobject-introspection-unwrapped.overrideAttrs (previousAttrs: {
>    pname = "gobject-introspection-wrapped";
> -  postFixup = ''
> +  depsTargetTargetPropagated = [ gobject-introspection-unwrapped ];

> How important is modemmanager for non-phone devices? Is it in the closure of a lot of packages?

It's a dep of networkmanager 

Updating the 2 packages should be simple @jtojnar I can do them here or you can do them in a separate pr
