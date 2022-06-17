From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building static-linux-musl binary with clang: gcc_eh library not found
Date: Fri, 17 Jun 2022 07:05:57 +0000
Message-ID: <177129.c1158562483@nixpkgs.nixlore.dev>
In-Reply-To: <177129@nixpkgs.nixlore.dev>
References: <177129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177129#issuecomment-1158562483
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, according to this mailing list [entry](https://gcc.gnu.org/legacy-ml/gcc-patches/2005-02/msg00541.html), this behavior is kind of expected (although it is quite old -- is this still the case?):
> In the --enable-shared configuration we have:
> 
>   libgcc.a	-	Support routines, not including EH
>   libgcc_eh.a	-	EH support routines
>   libgcc_s.so	-	Support routines, including EH
> 
> In the --disable-shared configuration we have:
> 
>   libgcc.a	-	That's all you get, folks - all routines

Which part of the nix cc toolchain adds the flag for libgcc_eh then? Maybe it is just not needed?

\edit: It seems that clang itself is adding these flags for the linker, so it expects `libgcc_eh.a` to be there when linking statically (e.g. see https://github.com/llvm/llvm-project/blob/26041e17006cf30e9c2d06706fe6bd3fa818e356/clang/test/Driver/linux-ld.c#L171-L177)

I work-around that problem currently by creating an empty `libgcc_eh.a` library and adding its path to the linker search directories.
