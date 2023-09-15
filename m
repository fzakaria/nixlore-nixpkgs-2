From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jna: add macos platforms
Date: Fri, 15 Sep 2023 23:53:08 +0000
Message-ID: <255007.rc1327869426@nixpkgs.nixlore.dev>
In-Reply-To: <255007.patch.3b605d204dae@nixpkgs.nixlore.dev>
References: <255007@nixpkgs.nixlore.dev> <255007.patch.3b605d204dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255007#discussion_r1327869426
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/jna/default.nix b/pkgs/development/java-modules/jna/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>      description = "Java Native Access";
>      license = with licenses; [ lgpl21 asl20 ];
>      maintainers = with maintainers; [ nagy ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ [ "x86_64-darwin" "aarch64-darwin" "i686-darwin" ];


```suggestion
    platforms = platforms.linux ++ platforms.darwin;
```

Only extra value would be armv7
