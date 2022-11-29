From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: fix build
Date: Tue, 29 Nov 2022 07:34:38 +0000
Message-ID: <203532.rc1034389017@nixpkgs.nixlore.dev>
In-Reply-To: <203532.rc1034383017@nixpkgs.nixlore.dev>
References: <203532@nixpkgs.nixlore.dev> <203532.rc1034383017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203532#discussion_r1034389017
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30042,7 +30042,9 @@ with pkgs;
>  
>    ladspa-sdk = callPackage ../applications/audio/ladspa-sdk { };
>  
> -  ladybird = qt6.callPackage ../applications/networking/browsers/ladybird { };
> +  ladybird = qt6Packages.callPackage ../applications/networking/browsers/ladybird {
> +    stdenv = if stdenv.isDarwin then llvmPackages_14.stdenv else gcc11Stdenv;
> +  };

@fgaz this makes it easier for others to use `ladybird.override` to change what it uses for `stdenv`.
