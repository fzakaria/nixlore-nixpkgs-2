From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: fix outdated built-in msbuild for unity
Date: Fri, 19 Mar 2021 12:47:50 +0000
Message-ID: <98435.rc597650397@nixpkgs.nixlore.dev>
In-Reply-To: <98435.patch.fc3f2b8771ee@nixpkgs.nixlore.dev>
References: <98435@nixpkgs.nixlore.dev> <98435.patch.fc3f2b8771ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98435#discussion_r597650397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -26,8 +29,13 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/bin
>      cd ..
>      cp -r src $out/
> -    ls -al $out/src
> -    makeWrapper ${mono5}/bin/mono $out/bin/omnisharp \
> +    rm -rf $out/src/.msbuild

```suggestion
    rm -r $out/src/.msbuild
```
