From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: disable tests on risc-v
Date: Sat, 27 May 2023 18:39:09 +0000
Message-ID: <234472.rc1208099742@nixpkgs.nixlore.dev>
In-Reply-To: <234472.patch.0f7191d6d962@nixpkgs.nixlore.dev>
References: <234472@nixpkgs.nixlore.dev> <234472.patch.0f7191d6d962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234472#discussion_r1208099742
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwacom/default.nix b/pkgs/development/libraries/libwacom/default.nix
> @@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
>      libgudev
>    ];
>  
> -  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
> +  doCheck = stdenv.hostPlatform == stdenv.buildPlatform && !stdenv.buildPlatform.isRiscV;

It would be more robust to do something like this, right?

```suggestion
  doCheck = stdenv.hostPlatform == stdenv.buildPlatform && lib.meta.availableOn stdenv.hostPlatform valgrind;
```
