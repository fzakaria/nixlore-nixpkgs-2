From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 1.4.0 -> 1.4.2
Date: Mon, 05 Sep 2022 21:20:54 +0000
Message-ID: <189712.c1237464233@nixpkgs.nixlore.dev>
In-Reply-To: <189712@nixpkgs.nixlore.dev>
References: <189712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189712#issuecomment-1237464233
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would also be good if we could de-vendor the bundled `tbb` and `mimalloc` at some point.

I've managed to compile it with our mimalloc. I didn't however make our TBB work with mold: I even tried doing something like [this](https://gist.github.com/azahi/9f37c14f231c889a51e1d7712f2040cc) because our TBB doesn't supply a CMake module but that didn't work because of (I'm assuming) how old out TBB is. Upstream also [suggests](https://github.com/rui314/mold/blob/ecdb6034af184196ef2fe872255ce2941cfca1d7/Makefile#L84-L87) not to use a non-vendored version of it for the time being.

I would be glad if someone could help me check if this works on MacOS because waiting for ofborg to build this is going to take a while.
