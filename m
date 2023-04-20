From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Thu, 20 Apr 2023 17:27:25 +0000
Message-ID: <114024.rc1172896700@nixpkgs.nixlore.dev>
In-Reply-To: <114024.patch.12c2eae2c50f@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev> <114024.patch.12c2eae2c50f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#discussion_r1172896700
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
> @@ -112,8 +138,26 @@ let
> [...]
> +      --symlink /etc/ld.so.cache ${glibc}/etc/ld.so.cache \
> +      --ro-bind ${glibc}/etc/rpc ${glibc}/etc/rpc \
> +      --remount-ro ${glibc}/etc \
> +      --tmpfs ${pkgsi686Linux.glibc}/etc \
> +      --symlink /etc/ld.so.conf ${pkgsi686Linux.glibc}/etc/ld.so.conf \
> +      --symlink /etc/ld.so.cache ${pkgsi686Linux.glibc}/etc/ld.so.cache \
> +      --ro-bind ${pkgsi686Linux.glibc}/etc/rpc ${pkgsi686Linux.glibc}/etc/rpc \
> +      --remount-ro ${pkgsi686Linux.glibc}/etc \

This broke fhsenv bubblewrap usage on non x86 systems.

```
❯ nix-build -A platformio --system aarch64-linux
error: i686 Linux package set can only be used with the x86 family.
