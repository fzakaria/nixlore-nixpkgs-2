From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 21 May 2023 03:40:56 +0000
Message-ID: <186484.rc1199690366@nixpkgs.nixlore.dev>
In-Reply-To: <186484.rc1193144512@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.rc1193144512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1199690366
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/serenity/libc.nix b/pkgs/os-specific/serenity/libc.nix
> @@ -0,0 +1,105 @@
> [...]
> +    echo "" > Tests/LibELF/CMakeLists.txt
> +  '';
> +
> +  depsBuildBuild =
> +    [
> +      buildPackages.stdenv.cc
> +      pkgsBuildBuild.cmake
> +      pkgsBuildBuild.ninja

`pkgsBuildHost` causes infinite recursion. idk
