From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel config: disable DEBUG_INFO_REDUCED
Date: Sat, 04 Jun 2022 04:20:18 +0000
Message-ID: <176162.rc889470837@nixpkgs.nixlore.dev>
In-Reply-To: <176162.patch.47f9f0478839@nixpkgs.nixlore.dev>
References: <176162@nixpkgs.nixlore.dev> <176162.patch.47f9f0478839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176162#discussion_r889470837
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -41,6 +41,9 @@ let
>          (whenBetween "5.2" "5.18" yes)
>        ];
>        DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT = whenAtLeast "5.18" yes;
> +      # Reduced debug info conflict with BTF and have been enabled in
> +      # aarch64 defconfig since 5.13
> +      DEBUG_INFO_REDUCED        = no;

For linux 4.19, I get: `error: unused option: DEBUG_INFO_REDUCED` can you add a lower bound to avoid breaking older kernels?
