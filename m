From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Fri, 29 Apr 2022 09:59:48 +0000
Message-ID: <168113.rc861663445@nixpkgs.nixlore.dev>
In-Reply-To: <168113.patch.c0085404bd9d@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev> <168113.patch.c0085404bd9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#discussion_r861663445
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -24,7 +24,7 @@ let
>        flex bison python rsync
>      ];
>  
> -    extraIncludeDirs = lib.optional stdenvNoCC.hostPlatform.isPowerPC ["ppc"];
> +    extraIncludeDirs = lib.optional stdenvNoCC.hostPlatform.isPower32BigEndian ["ppc"];

This is a bit bizarre and I have no clue what this is supposed to be doing, so let's not touch it. Interestingly the only dir this could be referring to is `sound/ppc` which is a bit confusing to me.

@Ericson2314 `extraIncludeDirs` is only used here in `nixpkgs`, maybe we can remove it?
