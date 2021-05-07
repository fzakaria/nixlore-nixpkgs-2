From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Fri, 07 May 2021 09:13:35 +0000
Message-ID: <117591.rc628055315@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc610327876@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc610327876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r628055315
X-GitHub-Login: s1341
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

The kernel we get from the repo is not in a top level directory. So when we unpack we get all the directories that would normally be under that top level directory instead. Thus we need to set sourceRoot to the current directory.
