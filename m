From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: switch to CMake
Date: Sun, 16 Oct 2022 15:50:45 +0000
Message-ID: <196123.rc996458949@nixpkgs.nixlore.dev>
In-Reply-To: <196123.rc996354229@nixpkgs.nixlore.dev>
References: <196123@nixpkgs.nixlore.dev> <196123.rc996354229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196123#discussion_r996458949
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
> @@ -1,16 +1,14 @@
> [...]
>  , chromium
>  , grpc
>  , haskellPackages
>  , mercurial
> -, ninja
> -, python3
> +, python3Packages
> +, enableShared ? stdenv.hostPlatform.isStatic

Actually, I've now changed it to
```nix
cmakeFlags = lib.optional (!stdenv.hostPlatform.isStatic) "-DBUILD_SHARED_LIBS:BOOL=ON";
```
because, apparently, the non-`pkgsStatic` version doesn't build shared libraries by default for some reason and this will prevent us from linking against these libraries.
