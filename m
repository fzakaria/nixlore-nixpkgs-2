From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 3.1.1 -> 3.1.2
Date: Sun, 27 Aug 2023 16:09:19 +0000
Message-ID: <251796.rc1306688692@nixpkgs.nixlore.dev>
In-Reply-To: <251796.patch.21590ff50dbb@nixpkgs.nixlore.dev>
References: <251796@nixpkgs.nixlore.dev> <251796.patch.21590ff50dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251796#discussion_r1306688692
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

What is the reasoning for removing this sed? I cannot find what changed to allow its removal.
