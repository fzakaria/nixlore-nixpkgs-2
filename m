From: "kubkon" <kubkon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig_0_10: fix macOS build
Date: Tue, 14 Mar 2023 13:03:18 +0000
Message-ID: <221153.c1468066805@nixpkgs.nixlore.dev>
In-Reply-To: <221153@nixpkgs.nixlore.dev>
References: <221153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221153#issuecomment-1468066805
X-GitHub-Login: kubkon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can make 0.10 the default on darwin as well.
> 
> ```diff
> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> index a0d1e76e1c3..62a5de4e4df 100644
> --- a/pkgs/top-level/all-packages.nix
> +++ b/pkgs/top-level/all-packages.nix
> @@ -24198,8 +24198,7 @@ with pkgs;
>    zig_0_10 = darwin.apple_sdk_11_0.callPackage ../development/compilers/zig/0.10.nix {
>      llvmPackages = llvmPackages_15;
>    };
> -  # Zig 0.10.1 is broken on Darwin, so use 0.9.1 on Darwin instead.
> -  zig = if stdenv.isDarwin then zig_0_9 else zig_0_10;
> +  zig = zig_0_10;
>  
>    zimlib = callPackage ../development/libraries/zimlib { };
>  
> ```

Done!
