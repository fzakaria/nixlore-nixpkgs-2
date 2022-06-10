From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kvmfr fails to build when compiling kernel with clang
Date: Fri, 10 Jun 2022 23:23:31 +0000
Message-ID: <171995.c1152797787@nixpkgs.nixlore.dev>
In-Reply-To: <171995@nixpkgs.nixlore.dev>
References: <171995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171995#issuecomment-1152797787
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case this issue was caused by `makeFlags` defined on the kernel which were not picked up by the `system76-io` module.

Workaround:

```
overrideModules =
  let
    f = m: (m.override { stdenv = stdenvLLVM; }).overrideAttrs (_: {
      makeFlags = [ "LLVM=1" "LLVM_IAS=1" ];
    });
  in
  self: prev: {
    system76 = f prev.system76;
    system76-io = f prev.system76-io;
  };
```

```
boot.kernelPackages = myCustomKernelPackages.extend overrideModules;
```
