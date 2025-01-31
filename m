From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccache doesn't work for linux kernel
Date: Fri, 31 Jan 2025 10:11:55 +0000
Message-ID: <153343.c2626834875@nixpkgs.nixlore.dev>
In-Reply-To: <153343@nixpkgs.nixlore.dev>
References: <153343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153343#issuecomment-2626834875
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, apparently I was missing `export CCACHE_SLOPPINESS=random_seed`. This gets rid of `-frandom-seed=<str>` for gcc. The <str> is the last part of the derivation hash which would be different for every new kernel. This is actually mentioned above https://github.com/NixOS/nixpkgs/issues/153343#issuecomment-1254656444 :D Now ccache seems to work for kernel builds.

My ccache env:
```
export CCACHE_DEBUG=1
export CCACHE_MAXSIZE=10G # I suppose won't have any effect
export CCACHE_DEBUGDIR=/var/cache/ccache/ccache-debug-5 # isn't necessary
export CCACHE_DIR=/var/cache/ccache/
export CCACHE_SLOPPINESS=random_seed
export KBUILD_BUILD_TIMESTAMP=""
export SOURCE_DATE_EPOCH=0 # isn't necessary
```
