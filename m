From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfig: Install icons and fix desktop file
Date: Wed, 23 Mar 2022 02:38:08 +0000
Message-ID: <165317.rc832793778@nixpkgs.nixlore.dev>
In-Reply-To: <165317.patch.974ede575bbe@nixpkgs.nixlore.dev>
References: <165317@nixpkgs.nixlore.dev> <165317.patch.974ede575bbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165317#discussion_r832793778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/xfig/default.nix b/pkgs/applications/graphics/xfig/default.nix
> @@ -35,6 +36,7 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      sed -i 's:"fig2dev":"${fig2dev}/bin/fig2dev":' src/main.c
> +    sed -i 's:/usr/bin/:'$out'/bin/:' xfig.desktop

Normally we use subsituteInPlace for this kind of stuff because it logs when no match is found.
