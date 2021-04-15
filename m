From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Decouple from JDK 8 and support Java Toolchains
Date: Thu, 15 Apr 2021 15:40:14 +0000
Message-ID: <119444.rc614181475@nixpkgs.nixlore.dev>
In-Reply-To: <119444.patch.01f4c7ec881a@nixpkgs.nixlore.dev>
References: <119444@nixpkgs.nixlore.dev> <119444.patch.01f4c7ec881a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119444#discussion_r614181475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
> @@ -7,9 +7,7 @@ let
>    update = ".0.3";
>    build = "1";
>    repover = "${major}${update}+${build}";
> -  gradle_ = (gradleGen.override {
> -    java = openjdk11-bootstrap;
> -  }).gradle_4_10;
> +  gradle_ = gradle_4_10.override { jdk = openjdk11-bootstrap; };

```
undefined variable 'gradle_4_10' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/development/compilers/openjdk/openjfx/11.nix:10:13
```
