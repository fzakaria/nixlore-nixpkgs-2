From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bionic: use fetchzip for everything
Date: Fri, 14 May 2021 23:33:15 +0000
Message-ID: <123010.rc632858860@nixpkgs.nixlore.dev>
In-Reply-To: <123010.patch.52753af8b3e6@nixpkgs.nixlore.dev>
References: <123010@nixpkgs.nixlore.dev> <123010.patch.52753af8b3e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123010#discussion_r632858860
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -30,7 +30,8 @@ let
>  
>      hardeningDisable = lib.optional stdenvNoCC.buildPlatform.isDarwin "format";
>  
> -    sourceRoot = lib.optionalString stdenvNoCC.hostPlatform.isAndroid ".";
> +    # FIXME: remove, was left over to prevent a mass rebuild
> +    sourceRoot = "";

This is already targeting staging, so leaving the attribute will not prevent mass rebuilds for consumers.
