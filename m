From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: only use buildFHSEnvBubblewrap on x86
Date: Sat, 22 Apr 2023 18:23:16 +0000
Message-ID: <227479.rc1174447372@nixpkgs.nixlore.dev>
In-Reply-To: <227479.patch.3d75bb70e732@nixpkgs.nixlore.dev>
References: <227479@nixpkgs.nixlore.dev> <227479.patch.3d75bb70e732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227479#discussion_r1174447372
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -371,7 +371,7 @@ with pkgs;
>  
>    buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
>  
> -  buildFHSEnv = buildFHSEnvBubblewrap;
> +  buildFHSEnv = if stdenv.hostPlatform.isx86 then buildFHSEnvBubblewrap else buildFHSEnvChroot;
>    buildFHSEnvChroot = callPackage ../build-support/build-fhsenv-chroot { }; # Deprecated; use buildFHSEnv/buildFHSEnvBubblewrap

`buildFHSEnvChroot` is still... deprecated. Also, ofborg does not pass.

@ak2k Would you please check if #227510 works? I created that PR in the context of `nextflow`, but `boinc` ~might~ also works.
