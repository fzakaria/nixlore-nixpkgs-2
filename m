From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Fri, 08 Jul 2022 00:22:55 +0000
Message-ID: <177538.rc916367519@nixpkgs.nixlore.dev>
In-Reply-To: <177538.rc916227932@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.rc916227932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r916367519
X-GitHub-Login: Artturin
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

i think it is fine the way it is
