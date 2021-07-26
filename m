From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnat{6,9,10,11}: support building a cross-compiler
Date: Mon, 26 Jul 2021 08:03:23 +0000
Message-ID: <131136.rc676380171@nixpkgs.nixlore.dev>
In-Reply-To: <131136.patch.2d191482f601@nixpkgs.nixlore.dev>
References: <131136@nixpkgs.nixlore.dev> <131136.patch.2d191482f601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131136#discussion_r676380171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
> @@ -199,7 +199,9 @@ stdenv.mkDerivation ({
>    nativeBuildInputs = [ texinfo which gettext ]
>      ++ (optional (perl != null) perl)
>      ++ (optional javaAwtGtk pkg-config)
> -    ++ (optional (with stdenv.targetPlatform; isVc4 || isRedox) flex);
> +    ++ (optional (with stdenv.targetPlatform; isVc4 || isRedox) flex)
> +    ++ (optional langAda gnatboot)

```suggestion
    ++ optional (with stdenv.targetPlatform; isVc4 || isRedox) flex
    ++ optional langAda gnatboot
```
