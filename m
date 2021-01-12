From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: propose exporting headers to $out/usr/include
Date: Tue, 12 Jan 2021 03:49:40 +0000
Message-ID: <109078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109078
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally we export headers to `$out/include`. However, according to https://clang.llvm.org/docs/UsersManual.html#relocatable-pch-files
> If the headers are installed in some other system root, the -isysroot option can be used provide a different system root from which the headers will be based. For example, -isysroot /Developer/SDKs/MacOSX10.4u.sdk will look for mylib.h in /Developer/SDKs/MacOSX10.4u.sdk/usr/include/mylib.h.

In order to use `-isysroot`, the prefix `/usr` can not be striped, otherwise we can only use `-I`. I have found several cases where we are patching Makefile with `-I${someLib}/include`, but in fact we could have it solved  by simply setting variable `SDKROOT=${someLib}`. 

Therefore, I hope we can make an agreement following apple's sdk structure, for darwin libraries we should use `$out/usr/include` `$out/usr/lib` rather than `$out/include` `$out/lib`, and `$out/System/Library` rather than `$out/Library`.

ping @LnL7 @matthewbauer @Infinisil @SuperSandro2000 @siraben

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109078
