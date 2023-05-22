From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Mon, 22 May 2023 09:29:03 +0000
Message-ID: <186484.rc1200248135@nixpkgs.nixlore.dev>
In-Reply-To: <186484.rc1193144512@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.rc1193144512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1200248135
X-GitHub-Login: alyssais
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

This happens because `stdenv.cc` on Serenity depends on (evaluating) `openssl` for Serenity, and `openssl.separateDebugInfo` depends on `stdenv.cc`.  But `separateDebugInfo` is forced to Linux-only in make-derivation.nix, so breaking the cycle would be easy here — just swap that conditional so that `stdenv.hostPlatform.isLinux` is first, and then it won't need to try evaluating the value at all for non-Linux.
