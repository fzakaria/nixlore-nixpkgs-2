From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haxe_4_1,haxe_4_2: fix build on Darwin
Date: Tue, 20 Apr 2021 21:04:31 +0000
Message-ID: <119973.rc617030716@nixpkgs.nixlore.dev>
In-Reply-To: <119973.rc616979008@nixpkgs.nixlore.dev>
References: <119973@nixpkgs.nixlore.dev> <119973.rc616979008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119973#discussion_r617030716
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
> @@ -31,7 +31,7 @@ let
>        inherit version;
>  
>        buildInputs = [ zlib pcre neko ]
> -        ++ lib.optional (lib.versionAtLeast version "4.1") [ mbedtls ]
> +        ++ lib.optionals (lib.versionAtLeast version "4.1") ([ mbedtls ] ++ lib.optional stdenv.hostPlatform.isDarwin [ Security ])

> Also: Are you sure this issue doesn't affect 4.0 or any previous version?

Tested all packaged versions. 3.x and 4.0 compile fine, only 4.1 and 4.2 error out.

![Bildschirmfoto von 2021-04-20 22-11-11](https://user-images.githubusercontent.com/23431373/115457940-63fdd000-a225-11eb-9cff-ef877ca7f27f.png)
