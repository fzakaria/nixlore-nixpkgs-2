From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Fri, 16 Sep 2022 13:47:06 +0000
Message-ID: <155655.c1249386875@nixpkgs.nixlore.dev>
In-Reply-To: <155655@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1249386875
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could work but is untested:
```c
#include <stddef.h>
#include <stdbool.h>
#include <unistd.h>

int cache_add (int type, const void *key, size_t len, struct datahead *packet, bool first, struct database_dyn *table, uid_t owner, bool prune_wakeup) {
	return 0;
}
```
Build with:
```
gcc -Wall -Wextra -O3 -shared -fPIC -static-libgcc -o test.so test.c
```
Use with:
```nix
{
  systemd.services.nscd.environment.LD_PRELOAD = /path/to/test.so;
}
```
