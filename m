From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Mon, 01 Aug 2022 01:55:44 +0000
Message-ID: <184395.rc934082697@nixpkgs.nixlore.dev>
In-Reply-To: <184395.patch.633d5cb10fba@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.patch.633d5cb10fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r934082697
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -251,13 +265,19 @@ let
>  
>      inherit meta;
>    };
> +  platformTag =
> +    if stdenv.targetPlatform.isLinux then
> +      "manylinux2012_${stdenv.targetPlatform.linuxArch}"

```suggestion
      "manylinux2010_${stdenv.targetPlatform.linuxArch}"
```
