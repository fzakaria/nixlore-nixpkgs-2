From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghcWithPackages: fix dylib path issues of the boot libraries for GHC 9.6.
Date: Sat, 06 May 2023 14:21:18 +0000
Message-ID: <224542.c1537152425@nixpkgs.nixlore.dev>
In-Reply-To: <224542@nixpkgs.nixlore.dev>
References: <224542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224542#issuecomment-1537152425
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found another bug was lurking in `ghcWithPackages`, so I fixed it here: https://github.com/NixOS/nixpkgs/pull/224542/files#diff-2cd72dadd104d58b10c98c5467f9c4eb2f2b2cf431ad8abee5668031c0bf7d0eL149

When that `sed` line before the patch replaces `dynamic-library-dirs` in package conf, it swallows the next `data-dir:` line. 
To see that, compare ghc-pkg conf of `filepath` library between just after a fresh GHC build and wrapped ghcWithPackages env:   
```
(after-ghc-build)$ _build/stage1/bin/ghc-pkg describe filepath

name:                 filepath
version:              1.4.100.1

(...)

import-dirs:          ${pkgroot}/../lib/aarch64-osx-ghc-9.6.1/filepath-1.4.100.1
library-dirs:         ${pkgroot}/../lib/aarch64-osx-ghc-9.6.1/filepath-1.4.100.1
dynamic-library-dirs: ${pkgroot}/../lib/aarch64-osx-ghc-9.6.1
data-dir:
    ${pkgroot}/../share/aarch64-osx-ghc-9.6.1/filepath-1.4.100.1

hs-libraries:         HSfilepath-1.4.100.1
depends:
    base-4.18.0.0 bytestring-0.11.4.0 deepseq-1.4.8.1 exceptions-0.10.7
    template-haskell-2.20.0.0

haddock-interfaces:
    ${pkgroot}/../../doc/html/libraries/filepath-1.4.100.1/filepath.haddock

haddock-html:         ${pkgroot}/../../doc/html/libraries/filepath-1.4.100.1
pkgroot: "/Users/ianwookim/repo/srcc/ghc-9.6/_build/stage1/lib"
```
 
```
(in-wrapped-ghc-shell) $ ghc-pkg describe filepath 
name:                 filepath
version:              1.4.100.1

(...)

import-dirs:          ${pkgroot}/../lib/aarch64-osx-ghc-9.6.1/filepath-1.4.100.1
library-dirs:         ${pkgroot}/../lib/aarch64-osx-ghc-9.6.1/filepath-1.4.100.1
dynamic-library-dirs:
    /nix/store/zxmwvns8zg4ff47vw9hqgazjkiqa26kv-ghc-9.6.1-with-packages/lib/links
    ${pkgroot}/../share/aarch64-osx-ghc-9.6.1/filepath-1.4.100.1

hs-libraries:         HSfilepath-1.4.100.1
depends:
    base-4.18.0.0 bytestring-0.11.4.0 deepseq-1.4.8.1 exceptions-0.10.7
    template-haskell-2.20.0.0

haddock-interfaces:
    ${pkgroot}/../../../../7chf44x96fpr1di5gqqz828m3dznr1yy-ghc-9.6.1-doc/share/doc/ghc/html/libraries/filepath-1.4.100.1/filepath.haddock

haddock-html:
    ${pkgroot}/../../../../7chf44x96fpr1di5gqqz828m3dznr1yy-ghc-9.6.1-doc/share/doc/ghc/html/libraries/filepath-1.4.100.1
pkgroot: "/nix/store/zxmwvns8zg4ff47vw9hqgazjkiqa26kv-ghc-9.6.1-with-packages/lib/ghc-9.6.1/lib"
```
The last commit fixes this problem.
