From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itk: remove -march=corei7 and -mtune=native flags from cmake build files
Date: Fri, 16 Oct 2020 17:27:55 +0000
Message-ID: <100659.rc506619522@nixpkgs.nixlore.dev>
In-Reply-To: <100659.patch.83a1ce3d2b25@nixpkgs.nixlore.dev>
References: <100659@nixpkgs.nixlore.dev> <100659.patch.83a1ce3d2b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100659#discussion_r506619522
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/default.nix b/pkgs/development/libraries/itk/default.nix
> @@ -12,6 +12,12 @@ stdenv.mkDerivation rec {
>      sha256 = "1z7rmqrhgl7hfb3d0077kvp8vpi05r2zk3qyqzmv7bzbal5sqqhv";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace CMake/ITKSetStandardCompilerFlags.cmake  \
> +      --replace "-march=corei7" ""  \
> +      --replace "-mtune=native" ""
> +  '';

~Surely we need to restrict this to x86_64?~ ignore me
