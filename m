From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with gcc 11
Date: Fri, 20 Jan 2023 22:56:11 +0000
Message-ID: <211776.c1399047218@nixpkgs.nixlore.dev>
In-Reply-To: <211776@nixpkgs.nixlore.dev>
References: <211776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211776#issuecomment-1399047218
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm able to *actually* override the gcc version with this:
```diff
   nheko = libsForQt5.callPackage ../applications/networking/instant-messengers/nheko {
     stdenv = gcc11Stdenv;
+    mkDerivation = libsForQt5.mkDerivationWith gcc11Stdenv.mkDerivation;
   };
```

the `stdenv =` override is probably not strictly necessary then. no idea what are the implications of doing this though.

**edit:** but now there's a linker error:
```
[ 71%] Linking CXX executable nheko
/nix/store/i8rnhjwfzjwvdkbhzyldi81jvraiz232-binutils-2.39/bin/ld: nheko: hidden symbol `__aarch64_cas4_acq_rel' in /nix/store/pq4x2qmdfnr4y982zmxwjq61m40cnz5r-gcc-11.3.0/lib/gcc/aarch64-unknown-linux-gnu/11.3.0/libgcc.a(cas_4_4.o) is referenced by DSO
/nix/store/i8rnhjwfzjwvdkbhzyldi81jvraiz232-binutils-2.39/bin/ld: final link failed: bad value
collect2: error: ld returned 1 exit status
```
