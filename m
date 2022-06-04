From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel config: disable DEBUG_INFO_REDUCED
Date: Sat, 04 Jun 2022 08:48:11 +0000
Message-ID: <176162.rc889505467@nixpkgs.nixlore.dev>
In-Reply-To: <176162.rc889470837@nixpkgs.nixlore.dev>
References: <176162@nixpkgs.nixlore.dev> <176162.rc889470837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176162#discussion_r889505467
X-GitHub-Login: martinetd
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

Hmm, I didn't because the option appeared in v2.6.36 (! https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=d6f4ceb796ebf1a8c8a9ad4a8ea0d181aaec7de6 )

Since I'm not sure why it's not used for you and we only care about 5.13+ kernels I've just arbitrarily made that the limit, but it's a bit weird. Also, why didn't the config system complain about DEBUG_INFO_BTF not being asked when it was masked by DEBUG_INFO_REDUCED?.. I don't quite get this configuration system, sorry.
