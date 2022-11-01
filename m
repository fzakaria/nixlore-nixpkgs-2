From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsx86Darwin: init
Date: Tue, 01 Nov 2022 22:37:19 +0000
Message-ID: <161657.rc1010965485@nixpkgs.nixlore.dev>
In-Reply-To: <161657.patch.6a995fa92c89@nixpkgs.nixlore.dev>
References: <161657@nixpkgs.nixlore.dev> <161657.patch.6a995fa92c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161657#discussion_r1010965485
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -213,6 +213,18 @@ let
>        };
>      } else throw "i686 Linux package set can only be used with the x86 family.";
>  
> +    # x86_64-darwin packages for aarch64-darwin users to use with Rosetta for incompatible packages
> +    pkgsx86Darwin = if stdenv.hostPlatform.isDarwin then nixpkgsFun {
> +      overlays = [ (self': super': {
> +        pkgsx86Darwin = super';

```suggestion
        pkgsx86_64Darwin = super';
```
