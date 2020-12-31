From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: fix outdated built-in msbuild for unity
Date: Thu, 31 Dec 2020 14:58:40 +0000
Message-ID: <98435.rc550499731@nixpkgs.nixlore.dev>
In-Reply-To: <98435.rc550426642@nixpkgs.nixlore.dev>
References: <98435@nixpkgs.nixlore.dev> <98435.rc550426642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98435#discussion_r550499731
X-GitHub-Login: ericdallo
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

I don't think so, because on the line below, we need to rename the folder from bin to BIn
