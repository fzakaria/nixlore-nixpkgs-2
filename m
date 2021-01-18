From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: classify libraries in /usr/lib as system libraries
Date: Mon, 18 Jan 2021 22:54:06 +0000
Message-ID: <98565.rc559826439@nixpkgs.nixlore.dev>
In-Reply-To: <98565.patch.05d59672652b@nixpkgs.nixlore.dev>
References: <98565@nixpkgs.nixlore.dev> <98565.patch.05d59672652b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98565#discussion_r559826439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -70,6 +70,12 @@ stdenv.mkDerivation rec {
>    # CC_FOR_BUILD and CXX_FOR_BUILD are used to bootstrap cmake
>    + ''
>      configureFlags="--parallel=''${NIX_BUILD_CORES:-1} CC=$CC_FOR_BUILD CXX=$CXX_FOR_BUILD $configureFlags"
> +  ''
> +  # Detect dylibs in /usr/lib as system libraries on Darwin to correctly build App bundles
> +  + stdenv.lib.optionalString stdenv.isDarwin ''

```suggestion
  + lib.optionalString stdenv.isDarwin ''
```

As per recent contributing change.
