From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Wed, 23 Nov 2022 12:44:00 +0000
Message-ID: <146583.rc1030397220@nixpkgs.nixlore.dev>
In-Reply-To: <146583.rc1014644363@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev> <146583.rc1014644363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#discussion_r1030397220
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

> The original override (implicitly) takes it from `pkgs`, which is indeed wrong. I am saying get it from somewhere else and then it should be fine.

Sorry I don't quite understand. Do you ask to use `llvmPackages = pkgsHostHost.llvmPackages_latest` here? I'm not a fan of leaking details (where `llvmPackages` get used in the drv) into `all-packages.nix`.
