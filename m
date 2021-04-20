From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haxe_4_1,haxe_4_2: fix build on Darwin
Date: Tue, 20 Apr 2021 19:35:11 +0000
Message-ID: <119973.rc616979008@nixpkgs.nixlore.dev>
In-Reply-To: <119973.patch.e2bb60a11fad@nixpkgs.nixlore.dev>
References: <119973@nixpkgs.nixlore.dev> <119973.patch.e2bb60a11fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119973#discussion_r616979008
X-GitHub-Login: sternenseemann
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

I think this is a bit more readable this way. Also: Are you sure this issue doesn't affect 4.0 or any previous version?

```suggestion
        ++ lib.optionals (lib.versionAtLeast version "4.1") [ mbedtls ]
        ++ lib.optionals (lib.versionAtLeast version "4.1" && stdenv.hostPlatform.isDarwin) [ Security ]
```

Also using just `stdenv.isDarwin` is fine.
