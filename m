From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.15: refresh patches
Date: Wed, 13 Jul 2022 19:18:45 +0000
Message-ID: <180868.c1183588204@nixpkgs.nixlore.dev>
In-Reply-To: <180868@nixpkgs.nixlore.dev>
References: <180868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180868#issuecomment-1183588204
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I bisected correctly 091129a2aeaafb7c74383d9d94fa2e0ba140a9c7 `qt5.15: update to latest KDE patchsets` broke on `staging` snad `staging-next`:

```
$ nix build --no-link -f. -L qt515.qtscript
...
qtscript> qmakePrePhase
qtscript> qtPreHook
qtscript> unpacking sources
qtscript> unpacking source archive /nix/store/bizarc34kbi9pkklkgdmb8ivhnf73bp0-qtscript-5cec94b
qtscript> source root is qtscript-5cec94b
qtscript> patching sources
qtscript> applying patch /nix/store/qb3s26cvz21y87izab28454qh0k8y42k-qtscript.patch
qtscript> patching file src/3rdparty/javascriptcore/JavaScriptCore/wtf/Threading.h
qtscript> configuring
qtscript> fixQtBuiltinPaths: Fixing Qt builtin paths in `./examples/script/qstetrix/qstetrix.pro'...
qtscript> fixQtBuiltinPaths: Fixing Qt builtin paths in `./examples/script/qsdbg/qsdbg.pro'...
qtscript> fixQtBuiltinPaths: Fixing Qt builtin paths in `./examples/script/qscript/qscript.pro'...
qtscript> fixQtBuiltinPaths: Fixing Qt builtin paths in `./examples/script/marshal/marshal.pro'...
qtscript> fixQtBuiltinPaths: Fixing Qt builtin paths in `./examples/script/helloscript/helloscript.pro'...
qtscript> fixQtBuiltinPaths: Fixing Qt builtin paths in `./examples/script/defaultprototypes/defaultprototypes.pro'...
qtscript> fixQtBuiltinPaths: Fixing Qt builtin paths in `./examples/script/customclass/customclass.pro'...
qtscript> fixQtBuiltinPaths: Fixing Qt builtin paths in `./examples/script/context2d/context2d.pro'...
qtscript> fixQtBuiltinPaths: Fixing Qt builtin paths in `./examples/script/calculator/calculator.pro'...
qtscript> error: could not find version 5.15.5 in .qmake.conf
qtscript> hint: check .qmake.conf and update the package version in Nixpkgs
```
