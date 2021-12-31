From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell-updates] Packages fail with a linker error on darwin
Date: Fri, 31 Dec 2021 04:04:13 +0000
Message-ID: <152859.c1003260297@nixpkgs.nixlore.dev>
In-Reply-To: <152859@nixpkgs.nixlore.dev>
References: <152859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152859#issuecomment-1003260297
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The TLS.o file in the recent `haskellPackages.http-client-tls` can't be also read with `objdump -r`. The only difference between good and bad version is:
```
# nix-diff $(nix-store -q --deriver $(readlink good)) $(nix-store -q --deriver $(readlink bad))
- /nix/store/fi3ryfka2k040rs948qpprmwybhk0kzp-http-client-tls-0.3.5.3.drv:{out}
+ /nix/store/fn69csahirqjbgl0zk7d6b2sir72kxjc-http-client-tls-0.3.5.3.drv:{out}
• The input derivation named `http-client-0.6.4.1` differs
  - /nix/store/hwf8lzw2nw1rm0rmv0h4c8szv6czdqdc-http-client-0.6.4.1.drv:{out}
  + /nix/store/kai2akm955g9w96bjbd8xxa0794pmg5k-http-client-0.6.4.1.drv:{out}
  • The input derivation named `blaze-builder-0.4.2.2` differs
    - /nix/store/crjmsaz2251mrggi15i51mbl1gmkna06-blaze-builder-0.4.2.2.drv:{out}
    + /nix/store/ga7h5xbhgycsk1845744ry516qsrqnwl-blaze-builder-0.4.2.2.drv:{out}
    • The set of input derivation names do not match:
        + blaze-builder-0.4.2.2-r1.cabal
    • The environments do not match:
        prePatch=''
        echo "Replace Cabal file with edited version from mirror://hackage/blaze-builder-0.4.2.2/revision/1.cabal."
        cp /nix/store/7vh4ic8s5qlw8fg6yry1i0x0frz4h5a0-blaze-builder-0.4.2.2-r1.cabal blaze-builder.cabal
    ''
  • Skipping environment comparison
• Skipping environment comparison
```
doesn't correspond to anything meaningful:
```diff
--- /tmp/blaze-builder.cabal    2021-12-30 22:24:19.000000000 -0500
+++ /nix/store/7vh4ic8s5qlw8fg6yry1i0x0frz4h5a0-blaze-builder-0.4.2.2-r1.cabal  1969-12-31 19:00:01.000000000 -0500
@@ -1,5 +1,6 @@
 Name:                blaze-builder
 Version:             0.4.2.2
+x-revision: 1
 Synopsis:            Efficient buffered output.
 
 Description:
@@ -33,7 +34,7 @@
 Cabal-version:       >= 1.10
 
 Tested-with:
-  GHC == 9.2.0.20210821
+  GHC == 9.2.1
   GHC == 9.0.1
   GHC == 8.10.7
   GHC == 8.8.4
@@ -85,7 +86,7 @@
     , bytestring >= 0.9 && < 1.0
     , deepseq
     , ghc-prim
-    , text >= 0.10 && < 1.3
+    , text >= 0.10 && < 2.1
 
   if impl(ghc < 7.8)
      build-depends:  bytestring-builder
```
Looking at the object files I can't see anything special about either.
