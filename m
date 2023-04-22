From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: only use buildFHSEnvBubblewrap on x86
Date: Sat, 22 Apr 2023 21:24:13 +0000
Message-ID: <227479.rc1174465576@nixpkgs.nixlore.dev>
In-Reply-To: <227479.rc1174447372@nixpkgs.nixlore.dev>
References: <227479@nixpkgs.nixlore.dev> <227479.rc1174447372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227479#discussion_r1174465576
X-GitHub-Login: ak2k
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

@wegank It looks like you merged this into nixpkgs master; however, when I attempt to build unstable, I'm still getting the error. Is that because this commit isn't yet reflected in unstable or because there's more involved in addressing the build failure?
