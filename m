From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt: include qttranslations properly
Date: Sat, 16 Sep 2023 12:39:00 +0000
Message-ID: <246022.c1722221646@nixpkgs.nixlore.dev>
In-Reply-To: <246022@nixpkgs.nixlore.dev>
References: <246022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246022#issuecomment-1722221646
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this change, it's not possible to use qt5.qttranslations, or anything that depends on it, in `nativeBuildInputs` when cross compiling.  For example, `pkgsCross.aarch64-multiplatform.pkgsBuildHost.qt5.qttranslations` fails to build:

```
this derivation will be built:
  /nix/store/rfgxh3b2abdncfxyf5xhiwv9x2r35cad-qttranslations-5.15.10.drv
qttranslations> building '/nix/store/rfgxh3b2abdncfxyf5xhiwv9x2r35cad-qttranslations-5.15.10.drv'
qttranslations> Error: detected mismatched Qt dependencies:
qttranslations>     /nix/store/bnc68g66zdygbri398vwvq90s92l8xvl-qtbase-5.15.10-dev
qttranslations>     /nix/store/ddmypadxkl61f68lp8vif42rqp6ym3nm-qtbase-5.15.10-dev
error: build of '/nix/store/rfgxh3b2abdncfxyf5xhiwv9x2r35cad-qttranslations-5.15.10.drv' failed
```

This worked before this change, and is orthogonal to cross compiling qt itself — `pkgsBuildHost.qt5.qttranslations` should be exactly the same as `pkgsBuildBuild.qt5.qttranslations`, but somehow isn't any more.
