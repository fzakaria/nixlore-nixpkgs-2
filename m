From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sat, 05 Nov 2022 14:46:17 +0000
Message-ID: <146583.rc1014644885@nixpkgs.nixlore.dev>
In-Reply-To: <146583.rc1014644363@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev> <146583.rc1014644363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#discussion_r1014644885
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21195,7 +21195,6 @@ with pkgs;
>    libGLU = mesa_glu;
>  
>    mesa = callPackage ../development/libraries/mesa {
> -    llvmPackages = llvmPackages_latest;

The test `doesNotRelyOnTargetPlatform` cannot pass if we keep this override in `all-packages.nix`. But passes if we get `llvmPackages_latest` directly from arguments.
