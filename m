From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Mon, 10 May 2021 03:52:44 +0000
Message-ID: <117591.rc629033456@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc610327876@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc610327876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r629033456
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -1,26 +1,35 @@
> [...]
>  
>      extraIncludeDirs = lib.optional stdenvNoCC.hostPlatform.isPowerPC ["ppc"];
>  
>      inherit patches;
>  
>      hardeningDisable = lib.optional stdenvNoCC.buildPlatform.isDarwin "format";
>  
> +    sourceRoot = lib.optionalString stdenvNoCC.hostPlatform.isAndroid ".";

Ok
