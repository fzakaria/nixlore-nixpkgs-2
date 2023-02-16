From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openjdk/openjfx: bumps
Date: Thu, 16 Feb 2023 07:21:50 +0000
Message-ID: <205169.rc1108096380@nixpkgs.nixlore.dev>
In-Reply-To: <205169.rc1043760647@nixpkgs.nixlore.dev>
References: <205169@nixpkgs.nixlore.dev> <205169.rc1043760647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205169#discussion_r1108096380
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
> @@ -74,18 +64,15 @@ let
> [...]
>  
>  in makePackage {
>    pname = "openjfx-modular-sdk";
>  
>    gradleProperties = ''
>      COMPILE_MEDIA = true
> -    COMPILE_WEBKIT = true
> +    COMPILE_WEBKIT = false

Tagging this change as source of below error and a way to search nixpkgs for missing `jfxwebkit` (there is just 1 result so far):
```java.lang.UnsatisfiedLinkError: no jfxwebkit in java.library.path```
