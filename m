From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: fix outdated built-in msbuild for unity
Date: Thu, 31 Dec 2020 08:23:06 +0000
Message-ID: <98435.rc550426642@nixpkgs.nixlore.dev>
In-Reply-To: <98435.patch.fc3f2b8771ee@nixpkgs.nixlore.dev>
References: <98435@nixpkgs.nixlore.dev> <98435.patch.fc3f2b8771ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98435#discussion_r550426642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -25,9 +28,14 @@ stdenv.mkDerivation rec {
> [...]
>      mkdir -p $out/bin
>      cd ..
> -		cp -r src $out/
> -    ls -al $out/src
> -    makeWrapper ${mono5}/bin/mono $out/bin/omnisharp \
> +    cp -r src $out/
> +    rm -rf $out/src/.msbuild
> +    cp -r ${msbuild}/lib/mono/msbuild $out/src/.msbuild

Can we use ``ln -s`` here?
