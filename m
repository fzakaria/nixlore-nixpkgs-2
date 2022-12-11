From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openjdk/openjfx: bumps
Date: Sun, 11 Dec 2022 17:23:13 +0000
Message-ID: <205169.rc1045268975@nixpkgs.nixlore.dev>
In-Reply-To: <205169.rc1043760647@nixpkgs.nixlore.dev>
References: <205169@nixpkgs.nixlore.dev> <205169.rc1043760647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205169#discussion_r1045268975
X-GitHub-Login: asbachb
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

But what are the consequences? From my understanding WebKit is needed for WebView Component. If that toggle prevent the usage of JavaFX WebView component I guess this would be problematic as it's a ["JavaFX Key Feature"](https://blogs.oracle.com/java/post/javafx-webview-overview).
