From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Fri, 16 Sep 2022 13:38:41 +0000
Message-ID: <155655.c1249377754@nixpkgs.nixlore.dev>
In-Reply-To: <155655@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1249377754
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just from skimming the glibc source code, it may be enough to `LD_PRELOAD` a small library into nscd that has a `cache_add` function that acts as a noop.
Signature:
```c
/* Add a new entry to the cache.  The return value is zero if the function
   call was successful.
   This function must be called with the read-lock held.
   We modify the table but we nevertheless only acquire a read-lock.
   This is ok since we use operations which would be safe even without
   locking, given that the `prune_cache' function never runs.  Using
   the readlock reduces the chance of conflicts.  */
int
cache_add (int type, const void *key, size_t len, struct datahead *packet,
	   bool first, struct database_dyn *table,
	   uid_t owner, bool prune_wakeup)
```

[Source](https://github.com/bminor/glibc/blob/581c785bf31bc74430320c7856bbfa3875d025fe/nscd/cache.c#L136)
