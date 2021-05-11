From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bomutils: fix darwin build
Date: Tue, 11 May 2021 15:05:22 +0000
Message-ID: <122591.rc630261342@nixpkgs.nixlore.dev>
In-Reply-To: <122591.patch.b7b547b7c366@nixpkgs.nixlore.dev>
References: <122591@nixpkgs.nixlore.dev> <122591.patch.b7b547b7c366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122591#discussion_r630261342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/bomutils/default.nix b/pkgs/tools/archivers/bomutils/default.nix
> @@ -13,7 +13,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1i7nhbq1fcbrjwfg64znz8p4l7662f7qz2l6xcvwd5z93dnmgmdr";
>    };
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  makeFlags = [ "PREFIX=$(out)" ]
> +    ++ lib.optional stdenv.isDarwin "CXX=clang++";

```suggestion
    ++ lib.optional stdenv.isDarwin "CXX=${stdenv.cc.targetPrefix}c++";
```
