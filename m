From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openjdk/openjfx: bumps
Date: Sun, 11 Dec 2022 17:43:59 +0000
Message-ID: <205169.rc1045271653@nixpkgs.nixlore.dev>
In-Reply-To: <205169.rc1043760647@nixpkgs.nixlore.dev>
References: <205169@nixpkgs.nixlore.dev> <205169.rc1043760647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205169#discussion_r1045271653
X-GitHub-Login: thiagokokada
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

The consequences are what you listed.

> If that toggle prevent the usage of JavaFX WebView component I guess this would be problematic as it's a ["JavaFX Key Feature"](https://blogs.oracle.com/java/post/javafx-webview-overview).

We [already don't ship](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/openjdk/openjfx/17.nix#L70) WebKit in `openjfx17` and nobody cares.

If there is a strong urge to get this feature back after we merge this PR we can work on it, but for now this is a security issue and we shouldn't delay it further.
