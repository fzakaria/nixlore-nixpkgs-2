From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: unbreak new kernels on 32-bit platforms
Date: Tue, 21 Jun 2022 15:47:25 +0000
Message-ID: <178256.rc902787552@nixpkgs.nixlore.dev>
In-Reply-To: <178256.patch.79e05fb16b1a@nixpkgs.nixlore.dev>
References: <178256@nixpkgs.nixlore.dev> <178256.patch.79e05fb16b1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178256#discussion_r902787552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -41,7 +41,7 @@ let
>          (whenBetween "5.2" "5.18" yes)
>        ];
>        DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT = whenAtLeast "5.18" yes;
> -      DEBUG_INFO_BTF            = whenAtLeast "5.2" (option yes);
> +      DEBUG_INFO_BTF            = whenAtLeast "5.2" (option (if stdenv.hostPlatform.is32bit && (versionAtLeast version "5.15") then no else yes));

We should add a comment here explaining why 32 bit has it disabled
