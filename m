From: "half-duplex" <half-duplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened profile may be setting unsuitable kernel parameters?
Date: Wed, 23 Mar 2022 04:48:12 +0000
Message-ID: <90704.c1075910745@nixpkgs.nixlore.dev>
In-Reply-To: <90704@nixpkgs.nixlore.dev>
References: <90704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90704#issuecomment-1075910745
X-GitHub-Login: half-duplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KSPP says `init_on_alloc`+`init_on_free` supersede both `slub_debug=P` and `page_poison=1`.
https://kernsec.org/wiki/index.php/Kernel_Self_Protection_Project/Recommended_Settings

> \# Wipe slab and page allocations (since v5.3)
\# Instead of "slub_debug=P" and "page_poison=1", a single place can control memory allocation wiping now.
\# The init_on_free is only needed if there is concern about minimizing stale data lifetime.
CONFIG_INIT_ON_ALLOC_DEFAULT_ON=y
CONFIG_INIT_ON_FREE_DEFAULT_ON=y

> \# Wipe slab and page allocations (Since v5.3; supersedes "slub_debug=P" and "page_poison=1" below)
\# See CONFIG_INIT_ON_ALLOC_DEFAULT_ON=y and CONFIG_INIT_ON_FREE_DEFAULT_ON=y above.
init_on_alloc=1
init_on_free=1

Additionally, use of `slub_debug` seems to disable kernel pointer hashing.
https://github.com/torvalds/linux/commit/792702911f581f7793962fbeb99d5c3a1b28f4c3
