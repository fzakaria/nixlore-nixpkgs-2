From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.23.0 -> 0.25.0
Date: Fri, 16 Sep 2022 10:25:28 +0000
Message-ID: <180001.rc972879176@nixpkgs.nixlore.dev>
In-Reply-To: <180001.patch.db29c11af5ff@nixpkgs.nixlore.dev>
References: <180001@nixpkgs.nixlore.dev> <180001.patch.db29c11af5ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180001#discussion_r972879176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -103,24 +113,34 @@ buildGoModule rec {
> [...]
> -    export GOPATH=$TMPDIR/go
>      export PATH=$out/libexec/tinygo:$PATH
> +    export HOME=$TMPDIR
>    '';
>  
> -  postBuild = ''
> +  postBuild = let
> +    tinygoForBuild = if stdenv.hostPlatform == stdenv.buildPlatform

```suggestion
    tinygoForBuild = if (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
```
