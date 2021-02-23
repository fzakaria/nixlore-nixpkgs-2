From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 23 Feb 2021 13:47:20 +0000
Message-ID: <114024.rc581047172@nixpkgs.nixlore.dev>
In-Reply-To: <114024.patch.12c2eae2c50f@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev> <114024.patch.12c2eae2c50f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#discussion_r581047172
X-GitHub-Login: Atemu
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

This could use some comments explaining why all these dirs is needed (for future reference)
