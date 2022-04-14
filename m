From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draco: 1.5.0 -> 1.5.2
Date: Thu, 14 Apr 2022 10:31:49 +0000
Message-ID: <165346.c1099039031@nixpkgs.nixlore.dev>
In-Reply-To: <165346@nixpkgs.nixlore.dev>
References: <165346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165346#issuecomment-1099039031
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This built on ofborg in this PR: https://github.com/NixOS/nixpkgs/pull/165346/checks?check_run_id=5661511449

But the dependency `ghc_filesystem` (which hasn't been changed since) now fails to build on `master`:

```
In file included from /nix/store/l1cds4dpaad47f1n6jwzva2sn1dzdn6a-glibc-2.34-115-dev/include/signal.h:328,
                 from /nix/store/l1cds4dpaad47f1n6jwzva2sn1dzdn6a-glibc-2.34-115-dev/include/sys/param.h:28,
                 from /build/source/include/ghc/filesystem.hpp:51,
                 from /build/source/test/filesystem_test.cpp:62:
/build/source/test/catch.hpp:7860:58: error: call to non-'constexpr' function 'long int sysconf(int)'
 7860 |     constexpr static std::size_t sigStackSize = 32768 >= MINSIGSTKSZ ? 32768 : MINSIGSTKSZ;
      |                                                          ^~~~~~~~~~~
In file included from /nix/store/l1cds4dpaad47f1n6jwzva2sn1dzdn6a-glibc-2.34-115-dev/include/bits/sigstksz.h:24,
                 from /nix/store/l1cds4dpaad47f1n6jwzva2sn1dzdn6a-glibc-2.34-115-dev/include/signal.h:328,
                 from /nix/store/l1cds4dpaad47f1n6jwzva2sn1dzdn6a-glibc-2.34-115-dev/include/sys/param.h:28,
                 from /build/source/include/ghc/filesystem.hpp:51,
                 from /build/source/test/filesystem_test.cpp:62:
/nix/store/l1cds4dpaad47f1n6jwzva2sn1dzdn6a-glibc-2.34-115-dev/include/unistd.h:640:17: note: 'long int sysconf(int)' declared here
  640 | extern long int sysconf (int __name) __THROW;
      |                 ^~~~~~~
```

Current Hydra: https://hydra.nixos.org/job/nixpkgs/trunk/ghc_filesystem.x86_64-linux

* Successful Hydra build on 2022-03-16: https://hydra.nixos.org/build/169516619
* Failing Hydra build on 2022-04-05: https://hydra.nixos.org/build/172228296 (cached from https://hydra.nixos.org/build/172075123)
