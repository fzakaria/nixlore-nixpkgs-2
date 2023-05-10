From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin.stdenv: Update to LLVM 15 and clang to 15.0.7
Date: Wed, 10 May 2023 20:11:37 +0000
Message-ID: <229786.rc1190350519@nixpkgs.nixlore.dev>
In-Reply-To: <229786.rc1190202249@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev> <229786.rc1190202249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786#discussion_r1190350519
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,403 +308,604 @@ rec {
> [...]
> -      __stdenvImpureHostDeps = commonImpureHostDeps;
> -      __extraImpureHostDeps = commonImpureHostDeps;
> +      inherit config;
>  
> -      initialPath = import ../generic/common-path.nix { inherit pkgs; };
> -      shell = "${pkgs.bash}/bin/bash";
> +      preHook = commonPreHook + ''
> +          export PATH_LOCALE=${prevStage.darwin.locale}/share/locale

It didn’t occur to me at the time, but I’ve fixed it in my local branch. I’ll be pushing an update to move `PATH_LOCALE` under the `targetPlatform` check and removing the comment later today (hopefully after I resolve the issue with an infinite recursion building xnu on x86_64-darwin).
