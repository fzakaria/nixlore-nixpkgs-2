From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: gobject-introspection from buildInputs to nativeBuildInputs
Date: Wed, 28 Jun 2023 19:51:11 +0000
Message-ID: <239191.rc1245689380@nixpkgs.nixlore.dev>
In-Reply-To: <239191.rc1238464808@nixpkgs.nixlore.dev>
References: <239191@nixpkgs.nixlore.dev> <239191.rc1238464808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239191#discussion_r1245689380
X-GitHub-Login: mkg20001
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

> because then cross would always just work

if having it twice breaks a particular usecase then let's just have it in nativeBuildInputs

otherwise whatever @bobby285271 prefers
