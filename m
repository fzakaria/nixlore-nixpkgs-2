From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: fix applying capabilities
Date: Thu, 14 Jan 2021 08:27:05 +0000
Message-ID: <109342.rc557186697@nixpkgs.nixlore.dev>
In-Reply-To: <109342.patch.eadffd915463@nixpkgs.nixlore.dev>
References: <109342@nixpkgs.nixlore.dev> <109342.patch.eadffd915463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109342#discussion_r557186697
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -23,182 +25,172 @@ extern char **environ;
> [...]
> -    {
> -        perror("cannot raise the capability into the Inheritable set\n");
> -        exit(1);
> +static char *wrapper_debug = "WRAPPER_DEBUG";
> +
> +#define CAP_SETPCAP 8
> +
> +#if __BYTE_ORDER == __BIG_ENDIAN

Unfamiliar with C best practices (or if this would even work), but maybe byteswap should be `include`d in here, rather than unconditionally?
```suggestion
#if __BYTE_ORDER == __BIG_ENDIAN
#include <byteswap.h>
```
