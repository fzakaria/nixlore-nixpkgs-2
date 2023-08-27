From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 3.1.1 -> 3.1.2
Date: Sun, 27 Aug 2023 16:19:42 +0000
Message-ID: <251796.rc1306690057@nixpkgs.nixlore.dev>
In-Reply-To: <251796.rc1306688692@nixpkgs.nixlore.dev>
References: <251796@nixpkgs.nixlore.dev> <251796.rc1306688692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251796#discussion_r1306690057
X-GitHub-Login: anthonyroussel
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

Hello, thanks for the review!

This regular expression does not match anything since v3 with this commit (from nov. 2018):

https://github.com/linux-audit/audit-userspace/commit/6d6c65e8e374ce31037e20b1cdc314808efd0e3c#diff-035369519d0ce9cf625d86e351f8a1f5d8dc0609349b0775f30d82b30418a0d5L34

So I removed this line to clean the package.
