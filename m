From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.15.1 -> 4.16.1.2
Date: Tue, 22 Dec 2020 18:14:40 +0000
Message-ID: <107126.rc547426639@nixpkgs.nixlore.dev>
In-Reply-To: <107126.rc547424013@nixpkgs.nixlore.dev>
References: <107126@nixpkgs.nixlore.dev> <107126.rc547424013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107126#discussion_r547426639
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/darwin.patch b/pkgs/tools/package-management/rpm/darwin.patch
> @@ -0,0 +1,33 @@
> [...]
> ++#ifdef __APPLE__
> ++#include <machine/endian.h>
> ++#include <libkern/OSByteOrder.h>
> ++#define htole32(x) OSSwapHostToLittleInt32(x)
> ++#define le32toh(x) OSSwapLittleToHostInt32(x)
> ++#else
> + #include <endian.h>
> ++#endif /* __APPLE__ */

Ok. Please also add the link to the patch file as suggested below.
