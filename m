From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.xnu: fix build on aarch64-darwin
Date: Fri, 08 Jul 2022 13:26:14 +0000
Message-ID: <179921.rc916814773@nixpkgs.nixlore.dev>
In-Reply-To: <179921.patch.fe63bc3b5de4@nixpkgs.nixlore.dev>
References: <179921@nixpkgs.nixlore.dev> <179921.patch.fe63bc3b5de4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179921#discussion_r916814773
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
> @@ -62,18 +69,25 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) ({
> [...]
>    HOST_GM4 = "m4";
>    MIGCC = "cc";
> -  ARCHS = "x86_64";
> +  ARCHS = if stdenv.isx86_64 then "x86_64" else "arm64";
> +  ARCH_CONFIGS = if stdenv.isx86_64 then "x86_64" else "arm64";
> +
> +  # fails on aarch64-darwin because of missing i386 headers
> +  doInstallCheck = stdenv.isx86_64;

Are you disabling our header list check here? Can we just add another list for arm64?
