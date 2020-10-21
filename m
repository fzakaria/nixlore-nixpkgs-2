From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator may cause crashes
Date: Wed, 21 Oct 2020 08:54:33 +0000
Message-ID: <100799.c713417740@nixpkgs.nixlore.dev>
In-Reply-To: <100799@nixpkgs.nixlore.dev>
References: <100799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100799#issuecomment-713417740
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well... I don't think this preloading we have in `environment.memoryAllocator` is done very well.  Looking at `ldd result/lib/linux/libclang_rt.scudo-x86_64.so`, there's even libstdc++, so I suspect you force-override all these libraries in the packages you run.  Of course, in usual cases they will be the same but not always &ndash; Nix people are used to mixing versions sometimes.  IMHO memory allocator overrides are meant to just replace a few particular functions, not whole libc, libstdc++, etc.

EDIT: still, I also don't know why runs in `nix-shell --pure` could be affected.
