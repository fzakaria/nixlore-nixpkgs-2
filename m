From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for cross compiling to ESP MCUs
Date: Wed, 03 Nov 2021 16:10:25 +0000
Message-ID: <144452.rc742103984@nixpkgs.nixlore.dev>
In-Reply-To: <144452.patch.eddd7faa17df@nixpkgs.nixlore.dev>
References: <144452@nixpkgs.nixlore.dev> <144452.patch.eddd7faa17df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144452#discussion_r742103984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -156,7 +163,8 @@ stdenv.mkDerivation ({
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = [ texinfo which gettext ]
> -    ++ (optional (perl != null) perl);
> +    ++ (optional (perl != null) perl)
> +    ++ (optional targetPlatform.isXtensa flex);

```suggestion
    ++ optional (perl != null) perl
    ++ optional targetPlatform.isXtensa flex;
```
