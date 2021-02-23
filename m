From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 23 Feb 2021 14:36:25 +0000
Message-ID: <114024.rc581088059@nixpkgs.nixlore.dev>
In-Reply-To: <114024.rc581047172@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev> <114024.rc581047172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#discussion_r581088059
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
> @@ -112,8 +138,19 @@ let
> [...]
> +      --symlink /etc/ld.so.cache ${glibc}/etc/ld.so.cache \
> +      --ro-bind ${glibc}/etc/rpc ${glibc}/etc/rpc \
> +      --remount-ro ${glibc}/etc \
> +      --tmpfs ${pkgsi686Linux.glibc}/etc \
> +      --symlink /etc/ld.so.conf ${pkgsi686Linux.glibc}/etc/ld.so.conf \
> +      --symlink /etc/ld.so.cache ${pkgsi686Linux.glibc}/etc/ld.so.cache \
> +      --ro-bind ${pkgsi686Linux.glibc}/etc/rpc ${pkgsi686Linux.glibc}/etc/rpc \
> +      --remount-ro ${pkgsi686Linux.glibc}/etc \

Sure, I will add them, like so:
```sh
# Our glibc will look for the cache in its own path in `/nix/store`.
# As such, we need a cache to exist there, because pressure-vessel
# depends on the existence of an ld cache. However, adding one
# globally proved to be a bad idea (see #100655), the solution we
# settled on being mounting one via bwrap.
# Also, the cache needs to go to both 32 and 64 bit glibcs, for games
# of both architectures to work.
```
