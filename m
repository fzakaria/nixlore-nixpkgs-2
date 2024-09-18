From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building static-linux-musl binary with clang: gcc_eh library not found
Date: Wed, 18 Sep 2024 03:30:07 +0000
Message-ID: <177129.c2357421528@nixpkgs.nixlore.dev>
In-Reply-To: <177129@nixpkgs.nixlore.dev>
References: <177129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177129#issuecomment-2357421528
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, according to this mailing list [entry](https://gcc.gnu.org/legacy-ml/gcc-patches/2005-02/msg00541.html), this behavior is kind of expected (although it is quite old -- is this still the case?):
> 
> > In the --enable-shared configuration we have:
> > libgcc.a	-	Support routines, not including EH
> > libgcc_eh.a	-	EH support routines
> > libgcc_s.so	-	Support routines, including EH
> > In the --disable-shared configuration we have:
> > libgcc.a	-	That's all you get, folks - all routines
> 
> Which part of the nix cc toolchain adds the flag for libgcc_eh then? Maybe it is just not needed?

It's added by the Clang driver: https://github.com/llvm/llvm-project/blob/135d92f903161e66ff82ab846acfbc5015ef3096/clang/lib/Driver/ToolChains/CommonArgs.cpp#L2055-L2066

It seems like we might want to patch this.
