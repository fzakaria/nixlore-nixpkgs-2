From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: fix darwin
Date: Fri, 16 Jun 2023 18:21:26 +0000
Message-ID: <238129.rc1232590686@nixpkgs.nixlore.dev>
In-Reply-To: <238129.patch.cfe665eb266e@nixpkgs.nixlore.dev>
References: <238129@nixpkgs.nixlore.dev> <238129.patch.cfe665eb266e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238129#discussion_r1232590686
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21426,6 +21426,7 @@ with pkgs;
>  
>    ispc = callPackage ../development/compilers/ispc {
>      inherit (llvmPackages) stdenv;
> +    xcode = darwin.xcode_14;

Went with xcode 14 simply because that's what the CI in ispc's repo was using
