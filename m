From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: refine assertion requiring pth support in clang
Date: Tue, 15 Feb 2022 02:56:30 +0000
Message-ID: <159990.rc806406364@nixpkgs.nixlore.dev>
In-Reply-To: <159990.patch.14b095df4d36@nixpkgs.nixlore.dev>
References: <159990@nixpkgs.nixlore.dev> <159990.patch.14b095df4d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159990#discussion_r806406364
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -31,8 +31,8 @@ assert enableShared || enableStatic;
>  assert enablePython -> stdenv.hostPlatform == stdenv.buildPlatform;
>  assert enableNumpy -> enablePython;
> 
> -# Boost <1.69 can't be build with clang >8, because pth was removed
> -assert with lib; ((toolset == "clang" && !(versionOlder stdenv.cc.version "8.0.0")) -> !(versionOlder version "1.69"));
> +# Boost <1.69 can't be built on linux with clang >8, because pth was removed
> +assert with lib; ((stdenv.isLinux && toolset == "clang" && !(versionOlder stdenv.cc.version "8.0.0")) -> !(versionOlder version "1.69"));

Btw, this belongs to meta.broken
