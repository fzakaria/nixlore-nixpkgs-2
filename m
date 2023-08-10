From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc >= 9.4 don't detect libc++ on darwin properly
Date: Thu, 10 Aug 2023 07:04:26 +0000
Message-ID: <248304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248304
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is evidenced by the diff to x86_64-linux in the package db entry for system-cxx-std-lib:

```diff
--- /nix/store/wal9f98sjsf3y61vf147xsxywm2niqsi-ghc-9.4.6/lib/ghc-9.4.6/package.conf.d/system-cxx-std-lib-1.0.conf	1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/dbimp2biq6d8lmnwlqc2612qni37k2z0-ghc-9.4.6/lib/ghc-9.4.6/package.conf.d/system-cxx-std-lib-1.0.conf	1970-01-01 01:00:01.000000000 +0100
@@ -1,12 +1,18 @@
-name:            system-cxx-std-lib
-version:         1.0
-visibility:      public
-id:              system-cxx-std-lib-1.0
-key:             system-cxx-std-lib-1.0
+name:                 system-cxx-std-lib
+version:              1.0
+visibility:           public
+id:                   system-cxx-std-lib-1.0
+key:                  system-cxx-std-lib-1.0
 synopsis:
     A placeholder for the system's C++ standard library implementation.
 
-category:        System
-abi:             00000000000000000000000000000000
-exposed:         True
-extra-libraries: c++ c++abi
+category:             System
+abi:                  00000000000000000000000000000000
+exposed:              True
+library-dirs:
+    /nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib
+
+dynamic-library-dirs:
+    /nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib/lib
+
+extra-libraries:      stdc++
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248304
