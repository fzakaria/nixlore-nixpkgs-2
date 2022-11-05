From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sat, 05 Nov 2022 15:03:13 +0000
Message-ID: <146583.rc1014646943@nixpkgs.nixlore.dev>
In-Reply-To: <146583.rc1014644363@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev> <146583.rc1014644363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#discussion_r1014646943
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21195,7 +21195,6 @@ with pkgs;
>    libGLU = mesa_glu;
>  
>    mesa = callPackage ../development/libraries/mesa {
> -    llvmPackages = llvmPackages_latest;

The original override (implicitly) takes it from `pkgs`, which is indeed wrong. I am saying get it from somewhere else and then it should be fine.
