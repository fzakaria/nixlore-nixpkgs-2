From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 07 Jul 2022 19:48:07 +0000
Message-ID: <177538.rc916227932@nixpkgs.nixlore.dev>
In-Reply-To: <177538.patch.a83d2f7c918a@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.patch.a83d2f7c918a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r916227932
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
> @@ -120,11 +124,21 @@ stdenv.mkDerivation rec {
>      rm $out/lib/libregress-1.0${stdenv.targetPlatform.extensions.sharedLibrary}
>    '';
>  
> +  # when cross-compiling and using the wrapper then when a package looks up the g_ir_X
> +  # variable with pkg-config they'll get the host version which can't be run
> +  # switch the variables to use g_ir_X from path instead of an absolute path
> +  postFixup = lib.optionalString (!lib.hasSuffix "wrapped" finalAttrs.pname) ''

This is kinda nasty, but I guess we cannot get around it. Can we get the "wrapped" name in a variable or should we just assume that it'll stay like this?
