From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] R: fix dylib install_name
Date: Sat, 13 Feb 2021 16:40:57 +0000
Message-ID: <113002.rc575686329@nixpkgs.nixlore.dev>
In-Reply-To: <113002.patch.52ddcfd5f603@nixpkgs.nixlore.dev>
References: <113002@nixpkgs.nixlore.dev> <113002.patch.52ddcfd5f603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113002#discussion_r575686329
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -32,7 +32,9 @@ stdenv.mkDerivation rec {
>      ./fix-failing-test.patch
>    ];
>  
> -  prePatch = lib.optionalString stdenv.isDarwin ''
> +  prePatch = stdenv.lib.optionalString stdenv.isDarwin ''

```suggestion
  prePatch = lib.optionalString stdenv.isDarwin ''
```
