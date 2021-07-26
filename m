From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnat{6,9,10,11}: support building a cross-compiler
Date: Mon, 26 Jul 2021 08:04:09 +0000
Message-ID: <131136.rc676380610@nixpkgs.nixlore.dev>
In-Reply-To: <131136.patch.c1632775ad95@nixpkgs.nixlore.dev>
References: <131136@nixpkgs.nixlore.dev> <131136.patch.c1632775ad95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131136#discussion_r676380610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnatboot/default.nix b/pkgs/development/compilers/gnatboot/default.nix
> @@ -1,15 +1,19 @@
>  { lib, stdenv, fetchurl }:
>  
> +if stdenv.hostPlatform != stdenv.targetPlatform
> +then builtins.throw "gnatboot can't cross-compile"

```suggestion
then throw "gnatboot can't cross-compile"
```
