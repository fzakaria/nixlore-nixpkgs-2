From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: manual-config: use a non-random path for $buildRoot
Date: Wed, 17 May 2023 22:46:11 +0000
Message-ID: <232508.c1552180154@nixpkgs.nixlore.dev>
In-Reply-To: <232508@nixpkgs.nixlore.dev>
References: <232508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232508#issuecomment-1552180154
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I was doing some double checking to file an upstream issue about this and I believe this fix works but I misunderstood the root cause. The kernel does already prevent leaking absolute paths to the source tree (via `-fmacro-prefix-map`) but it doesn't do anything automatic for the build tree (which needs to be set via `-fdebug-prefix-map`). I don't know why this isn't just done automatically by the kernel's build system, but us passing `-fdebug-prefix-map` might also fix this issue while keeping a randomized build dir path. Testing this right now, will know in 15-20min when the two kernel builds are done.
