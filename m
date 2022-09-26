From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hw-probe: fix for aarch64
Date: Mon, 26 Sep 2022 01:46:46 +0000
Message-ID: <192276.rc979502451@nixpkgs.nixlore.dev>
In-Reply-To: <192276.patch.24d090ded484@nixpkgs.nixlore.dev>
References: <192276@nixpkgs.nixlore.dev> <192276.patch.24d090ded484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192276#discussion_r979502451
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -100,15 +100,16 @@ stdenv.mkDerivation rec {
> [...]
>          inxi
>          vulkan-utils
>          i2c-tools
>          opensc
> -      ];
> +      ]
> +      # cpuid is only compatible with i686 and x86_64
> +      ++ lib.optional (lib.elem stdenv.hostPlatform.system cpuid.meta.platforms) cpuid;

Nice that it uses `cpuid.meta.platforms` rather than hardcoding `i686` and `x86_64` :+1:
