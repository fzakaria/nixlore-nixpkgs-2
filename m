From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Tue, 05 Jul 2022 14:46:15 +0000
Message-ID: <176661.c1175148348@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1175148348
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this branch supposed to fix go-1.18 on x86_64 macOS? I just tried on our project, but it still fails with the same link error:
```
/nix/store/60fw62y2ds1lvdifzjnypnbv05r4gx8q-go-1.18.3/share/go/pkg/tool/darwin_amd64/link: running clang failed: exit status 1
Undefined symbols for architecture x86_64:
  "_SecTrustEvaluateWithError", referenced from:
      _crypto/x509/internal/macos.x509_SecTrustEvaluateWithError_trampoline.abi0 in go.o
  "_utimensat", referenced from:
      _syscall.libc_utimensat_trampoline.abi0 in go.o
ld: symbol(s) not found for architecture x86_64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
