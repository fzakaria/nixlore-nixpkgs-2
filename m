From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.2.0 -> 7.0.0
Date: Tue, 29 Mar 2022 22:35:30 +0000
Message-ID: <165291.c1082437011@nixpkgs.nixlore.dev>
In-Reply-To: <165291@nixpkgs.nixlore.dev>
References: <165291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165291#issuecomment-1082437011
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais while qemu builds using the commit shown above, trying to actually run a known working image with a `q35` machine results in the following error, so my changes should not yet be considered a complete fix for darwin:

```
$ ./start-nixos.sh            
qemu-system-x86_64: warning: host doesn't support requested feature: CPUID.80000001H:ECX.svm [bit 2]
qemu-system-x86_64: warning: host doesn't support requested feature: CPUID.80000001H:ECX.svm [bit 2]
Assertion failed: (qemu_in_main_thread()), function blk_all_next, file ../block/block-backend.c, line 552.
```

Edit: the failing assertion line in question comes from the following commit: https://gitlab.com/qemu-project/qemu/-/commit/0439c5a4623d674efa0c72abd62ca6e98bb7cf87
This issue has otherwise been reported as affecting MacOS in general: https://gitlab.com/qemu-project/qemu/-/issues/926
