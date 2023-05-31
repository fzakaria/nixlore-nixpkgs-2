From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: fix configure script when using clang 16
Date: Wed, 31 May 2023 15:01:35 +0000
Message-ID: <235121.rc1211864560@nixpkgs.nixlore.dev>
In-Reply-To: <235121.patch.1364837d91fd@nixpkgs.nixlore.dev>
References: <235121@nixpkgs.nixlore.dev> <235121.patch.1364837d91fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235121#discussion_r1211864560
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unzip/implicit-declarations-fix.patch b/pkgs/tools/archivers/unzip/implicit-declarations-fix.patch
> @@ -0,0 +1,22 @@
> [...]
> +   return 0;
> +@@ -419,6 +419,9 @@
> +
> + echo Check for directory libraries
> + cat > conftest.c << _EOF_
> ++typedef struct _dir DIR;
> ++DIR* opendir(const char*);
> ++int closedir(DIR*);

I think the correct fix is to include the headers that define it:
```
#include <sys/types.h>
#include <dirent.h>
```
Maybe we could borrow the fix from other distributions?
