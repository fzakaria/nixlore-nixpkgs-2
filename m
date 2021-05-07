From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyopencl: enable package build for macOS
Date: Fri, 07 May 2021 22:43:37 +0000
Message-ID: <99921.rc628586976@nixpkgs.nixlore.dev>
In-Reply-To: <99921.patch.26da0ea95ded@nixpkgs.nixlore.dev>
References: <99921@nixpkgs.nixlore.dev> <99921.patch.26da0ea95ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99921#discussion_r628586976
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5837,7 +5837,7 @@ in {
>  
>    phonemizer = callPackage ../development/python-modules/phonemizer { };
>  
> -  pyopencl = callPackage ../development/python-modules/pyopencl { };
> +  pyopencl = callPackage ../development/python-modules/pyopencl { mesa_drivers = pkgs.mesa.drivers; };

sorry for nitpicking but this line is quite long
```suggestion
  pyopencl = callPackage ../development/python-modules/pyopencl {
    mesa_drivers = pkgs.mesa.drivers;
  };
```
