From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntk: fix build
Date: Sun, 16 May 2021 23:24:53 +0000
Message-ID: <123197.rc633153790@nixpkgs.nixlore.dev>
In-Reply-To: <123197.rc633042909@nixpkgs.nixlore.dev>
References: <123197@nixpkgs.nixlore.dev> <123197.rc633042909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123197#discussion_r633153790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cntk/default.nix b/pkgs/applications/science/math/cntk/default.nix
> @@ -33,6 +33,9 @@ in stdenv.mkDerivation rec {
>    # Force OpenMPI to use g++ in PATH.
>    OMPI_CXX = "g++";
>  
> +  # Uses some deprecated protobuf functions
> +  NIX_CFLAGS_COMPILE = ''-Wno-error=deprecated-declarations'';

```suggestion
  CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
```
