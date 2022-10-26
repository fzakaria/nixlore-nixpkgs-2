From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: fix darwin -> linux-mips cross-compilation
Date: Wed, 26 Oct 2022 18:52:12 +0000
Message-ID: <196502.rc1006073025@nixpkgs.nixlore.dev>
In-Reply-To: <196502.patch.b45cf446ea50@nixpkgs.nixlore.dev>
References: <196502@nixpkgs.nixlore.dev> <196502.patch.b45cf446ea50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196502#discussion_r1006073025
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -93,6 +93,9 @@ in {
>        };
>        patches = [
>           ./no-relocs.patch # for building x86 kernel headers on non-ELF platforms
> +      ] ++ lib.optionals (stdenvNoCC.buildPlatform.isDarwin &&

I think we generally try to have patches not be conditional.  Your patch already has `#ifdef APPLE` so it should be safe to apply it unconditionally, right?
