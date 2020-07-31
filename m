From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.binwalk: add dependencies
Date: Fri, 31 Jul 2020 17:14:47 +0000
Message-ID: <94268.rc463731414@nixpkgs.nixlore.dev>
In-Reply-To: <94268.rc463712718@nixpkgs.nixlore.dev>
References: <94268@nixpkgs.nixlore.dev> <94268.rc463712718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94268#discussion_r463731414
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cramfsprogs/include-sysmacros.patch b/pkgs/os-specific/linux/cramfsprogs/include-sysmacros.patch
> @@ -0,0 +1,12 @@
> [...]
> +index a2ef018959d..bec83c112d1 100644
> +--- a/mkcramfs.c
> ++++ b/mkcramfs.c
> +@@ -22,6 +22,7 @@
> +  * If you change the disk format of cramfs, please update fs/cramfs/README.
> +  */
> +
> ++#include <sys/sysmacros.h>

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=800316 states that:
> cramfs is unmaintained upstream, and in the kernel is deprecated in favour of squashfs

Which https://tracker.debian.org/pkg/cramfs confirms:
> This package is not in any development repository.
