From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.8.3 -> 0.9.4
Date: Fri, 17 Sep 2021 21:52:17 +0000
Message-ID: <138313.c922101292@nixpkgs.nixlore.dev>
In-Reply-To: <138313@nixpkgs.nixlore.dev>
References: <138313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138313#issuecomment-922101292
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
  In file included from crypto/rand/rand_unix.c:38:
  /nix/store/zhfzmfl57q33zc3hw8k3a4gl5hbymzwp-Libsystem-1238.60.2/include/CommonCrypto/CommonRandom.h:35:9: error: unknown type name 'CCCryptorStatus'
  typedef CCCryptorStatus CCRNGStatus;
          ^
  crypto/rand/rand_unix.c:385:47: error: use of undeclared identifier 'kCCSuccess'
      if (CCRandomGenerateBytes(buf, buflen) == kCCSuccess)
                                                ^
  2 errors generated.
  make[1]: *** [Makefile:4496: crypto/rand/rand_unix.o] Error 1
  make: *** [Makefile:177: build_libs] Error 2
  thread 'main' panicked at '


  Error building OpenSSL:
      Command: "make" "build_libs"
      Exit status: exit status: 2


      ', /private/tmp/nix-build-materialize-0.9.4.drv-0/materialize-0.9.4-vendor.tar.gz/openssl-src/src/lib.rs:479:13
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: build failed
```
