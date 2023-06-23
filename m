From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: gobject-introspection from buildInputs to nativeBuildInputs
Date: Fri, 23 Jun 2023 10:19:01 +0000
Message-ID: <239191.rc1239645651@nixpkgs.nixlore.dev>
In-Reply-To: <239191.rc1238464808@nixpkgs.nixlore.dev>
References: <239191@nixpkgs.nixlore.dev> <239191.rc1238464808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239191#discussion_r1239645651
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
> @@ -33,10 +33,10 @@ stdenv.mkDerivation rec {
>      pkg-config
>      which # for locale detection
>      libxml2 # for xml-stripblanks
> +    gobject-introspection
>    ];
>  
>    buildInputs = [
> -    gobject-introspection

gobject-introspection in nativeBuildInputs already propagates itself to buildInputs, so no need to have it in both, which is why i would prefer having it in nativeBuildInputs always because then cross would always just work
