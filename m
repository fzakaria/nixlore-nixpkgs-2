From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 3.1.1 -> 3.1.2
Date: Sun, 27 Aug 2023 16:28:50 +0000
Message-ID: <251796.rc1306691129@nixpkgs.nixlore.dev>
In-Reply-To: <251796.rc1306688692@nixpkgs.nixlore.dev>
References: <251796@nixpkgs.nixlore.dev> <251796.rc1306688692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251796#discussion_r1306691129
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

Ah i see. I am curious for why it was changed, as there does exist two other cases of `<sys/poll.h>` in other files, but are both 15 year old and not recent.
- https://github.com/linux-audit/audit-userspace/blob/d1ccd8f642e11ad65cdc8c7091e8ef0304a3fd3d/lib/netlink.c#L30
- https://github.com/linux-audit/audit-userspace/blob/d1ccd8f642e11ad65cdc8c7091e8ef0304a3fd3d/lib/netlink.c#L30
