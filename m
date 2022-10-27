From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: fix darwin -> linux-mips cross-compilation
Date: Thu, 27 Oct 2022 00:40:52 +0000
Message-ID: <196502.rc1006299757@nixpkgs.nixlore.dev>
In-Reply-To: <196502.rc1006073025@nixpkgs.nixlore.dev>
References: <196502@nixpkgs.nixlore.dev> <196502.rc1006073025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196502#discussion_r1006299757
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -93,6 +93,9 @@ in {
>        };
>        patches = [
>           ./no-relocs.patch # for building x86 kernel headers on non-ELF platforms
> +      ] ++ lib.optionals (stdenvNoCC.buildPlatform.isDarwin &&

Since linuxHeaders is a critical package, and this cross scenario is such an edge case, I opted to patch conditionally so it incurs zero overhead for maintainers trying to bump the linux version. The patch may silently fail in the future, and the onus would be on me to notice this and update the patch. I see this done for other exotic scenarios, such as musl or BSD support, so it seemed fitting here.

Anyway, this is a moot point, because your other suggestion doesn't require patching and seems like a better solution overall :)
