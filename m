From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Mon, 19 Jun 2023 06:40:35 +0000
Message-ID: <238154.c1596597064@nixpkgs.nixlore.dev>
In-Reply-To: <238154@nixpkgs.nixlore.dev>
References: <238154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1596597064
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything tests fine, rebooted the laptop with a complete system (bootloader, kernel, userspace) built this way.

~However the change made in gcc commit [e50084fa44cb68c447efc11e53ec16bf09a578c0](https://gcc.gnu.org/git/?p=gcc.git;a=blobdiff;f=gcc/configure.in;h=824008e4e69ff2e55a232963dd0e519a3cb7c227;hp=6360c2488ba2713fd1bcabf1cd2e117f84d72e3b;hb=e50084fa44cb68c447efc11e53ec16bf09a578c0;hpb=b348267b2e2243e76433b8b7798695787a80cd0e) needs to be made to `libstdc++` as well; I will send a patch to do that upstream and include it here.~

Edit: what I wrote in the previous paragraph is true, but I will do that in a separate PR after this one.  The only thing we need gccWithoutTargetLibc to do is compile `libgcc_s.so` and `glibc`, and neither of those need libstdc++.

Getting `gccWithoutTargetLibc` to produce a working `libgcc_s.so` is actually pretty urgent (see #240484), so I don't want it to wait.
