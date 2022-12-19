From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Mon, 19 Dec 2022 18:56:47 +0000
Message-ID: <194634.rc1052534162@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc1051950178@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc1051950178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1052534162
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21369,7 +21385,9 @@ with pkgs;
>    libGLU = mesa_glu;
>  
>    mesa = callPackage ../development/libraries/mesa {
> -    llvmPackages = llvmPackages_latest;
> +    # LLVM 15 isn't supported until MESA 22.2; use LLVM 14 for now:

Yep RDNA3 does hard-require LLVM15 (from personal hacking on #204125)
Though currently llvmPackages_git is good enough to get away it feels awfully hacky
