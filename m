From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for cross-compiling to mips64el
Date: Fri, 04 Mar 2022 11:25:38 +0000
Message-ID: <161162.rc819490124@nixpkgs.nixlore.dev>
In-Reply-To: <161162.patch.1c5154846809@nixpkgs.nixlore.dev>
References: <161162@nixpkgs.nixlore.dev> <161162.patch.1c5154846809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161162#discussion_r819490124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -34,6 +34,11 @@ assert enableNumpy -> enablePython;
>  # Boost <1.69 can't be built on linux with clang >8, because pth was removed
>  assert with lib; ((stdenv.isLinux && toolset == "clang" && !(versionOlder stdenv.cc.version "8.0.0")) -> !(versionOlder version "1.69"));
> 
> +# boost-context lacks support for the N32 ABI on mips64.  The build
> +# will succeed, but packages depending on boost-context will fail with
> +# a very cryptic error message.
> +assert !stdenv.hostPlatform.isMips64n32;

This should be done in broken instead.
