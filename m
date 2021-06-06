From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: memoryAllocator: error while loading shared libraries: libstdc++.so.6
Date: Sun, 06 Jun 2021 15:48:19 +0000
Message-ID: <125415.c855419641@nixpkgs.nixlore.dev>
In-Reply-To: <125415@nixpkgs.nixlore.dev>
References: <125415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125415#issuecomment-855419641
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can all possible applications be allowed to use the jemalloc library?

@Izorkin, AppArmor only blocks processes for which it has a profile loaded, which you can check with `aa-status`, so applications without a profile won't be denied access to `jemalloc` by AppArmor.
For the profiled processes, I've pushed a new PR to fix it: https://github.com/NixOS/nixpkgs/pull/125966
