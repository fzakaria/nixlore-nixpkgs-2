From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Silent runtime error due to not finding LLVMPolly.so
Date: Tue, 09 Jun 2020 19:30:36 +0000
Message-ID: <89954.c641524580@nixpkgs.nixlore.dev>
In-Reply-To: <89954@nixpkgs.nixlore.dev>
References: <89954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89954#issuecomment-641524580
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `OCL_ICD_VENDORS` is the way to go, as explained in the [documentation](https://github.com/pocl/pocl/blob/master/doc/sphinx/source/using.rst). You'll also need to build with `-DENABLE_LLVM=1 -DENABLE_HOST_CPU_DEVICES=1`, SLEEF is then on by default IIRC.

When you have it built, set `POCL_DEVICES=basic` to enable the CPU as a compute device.

I used to import things like llvmPackages.libstdcxxClang since I was getting some build errors without them. Seems that is not necessary anymore with clang_10 and llvm_10, nice. 

Anyhow even with the environment set up like yours I still get `build/lib/CL/libpocl.so.2.5.0: error: symbol lookup error: undefined symbol: _Z18getPollyPluginInfov (fatal)` when running clinfo with `LD_DEBUG=libs`.
