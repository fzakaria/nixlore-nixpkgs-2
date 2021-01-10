From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 10 Jan 2021 16:01:03 +0000
Message-ID: <92708.rc554587095@nixpkgs.nixlore.dev>
In-Reply-To: <92708.rc551938397@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.rc551938397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r554587095
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -17,15 +18,23 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ cmake pkgconfig ];
>  
>    propagatedBuildInputs = [ zlib libjpeg xz ]; #TODO: opengl support (bogus configure detection)
>  
>    enableParallelBuilding = true;
>  
> -  doCheck = true; # not cross;
> +  doCheck = false; # works when not using cmake

```suggestion
  doInstallCheck = true;
  installCheckTarget = "test";
```
