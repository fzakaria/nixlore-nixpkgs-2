From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 3.1.1 -> 3.1.2
Date: Sun, 27 Aug 2023 16:29:16 +0000
Message-ID: <251796.rc1306691167@nixpkgs.nixlore.dev>
In-Reply-To: <251796.rc1306688692@nixpkgs.nixlore.dev>
References: <251796@nixpkgs.nixlore.dev> <251796.rc1306688692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251796#discussion_r1306691167
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -18,20 +18,14 @@
> [...]
> 
> -  patches = [
> -    ./000-fix-static-attribute-malloc.diff
> -    ./001-ignore-flexible-array.patch
> -  ];
> -
>    postPatch = ''
> -    sed -i 's,#include <sys/poll.h>,#include <poll.h>\n#include <limits.h>,' audisp/audispd.c

From a git blame, i can see that the line was added for presumably musl support. https://github.com/NixOS/nixpkgs/commit/32b472dd9d69f7cb5fff32058767c72d0d9799e3
