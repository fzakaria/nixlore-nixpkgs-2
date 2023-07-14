From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: cross compilation support
Date: Fri, 14 Jul 2023 05:45:56 +0000
Message-ID: <229265.rc1263317043@nixpkgs.nixlore.dev>
In-Reply-To: <229265.rc1263091006@nixpkgs.nixlore.dev>
References: <229265@nixpkgs.nixlore.dev> <229265.rc1263091006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229265#discussion_r1263317043
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -129,16 +161,29 @@ let
> [...]
> +      buildPackages.${llvmPackages_attrName}.bintools
>        bison gperf
>      ];
>  
> +    depsBuildBuild = [
> +      buildPlatformLlvmStdenv
> +      buildPlatformLlvmStdenv.cc
> +      pkgsBuildBuild.pkg-config

Indeed!  46ef180391e6
