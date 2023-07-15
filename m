From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_testing_bcachefs: enable quota, POSIX ACL and useful debugging for tx
Date: Sat, 15 Jul 2023 10:43:38 +0000
Message-ID: <243516.rc1264383238@nixpkgs.nixlore.dev>
In-Reply-To: <243516.patch.9895d0b0c50d@nixpkgs.nixlore.dev>
References: <243516@nixpkgs.nixlore.dev> <243516.patch.9895d0b0c50d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243516#discussion_r1264383238
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -32,6 +32,13 @@
> [...]
> -      extraConfig = "BCACHEFS_FS m";
> +      extraConfig = ''
> +        BCACHEFS_FS m
> +        BCACHEFS_QUOTA y
> +        BCACHEFS_POSIX_ACL y
> +        # Small overhead in exchange of making it easier to debug random deadlocks and hangs
> +        # For now, it seems a good investment.
> +        BCACHEFS_DEBUG_TRANSACTIONS y

Isn't it [enabled](https://evilpiepirate.org/git/bcachefs.git/tree/fs/bcachefs/Kconfig) by default?

```
config BCACHEFS_DEBUG_TRANSACTIONS
	bool "bcachefs runtime info"
	depends on BCACHEFS_FS
	default y
```
