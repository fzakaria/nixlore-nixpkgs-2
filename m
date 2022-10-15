From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: switch to CMake
Date: Sat, 15 Oct 2022 20:58:44 +0000
Message-ID: <196123.rc996354229@nixpkgs.nixlore.dev>
In-Reply-To: <196123.patch.d4ca1b8a899d@nixpkgs.nixlore.dev>
References: <196123@nixpkgs.nixlore.dev> <196123.patch.d4ca1b8a899d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196123#discussion_r996354229
X-GitHub-Login: tobim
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

Why expose this in the signature? The `makeStaticLibraries` adapter already adds the CMake flag for `pkgsStatic`.
