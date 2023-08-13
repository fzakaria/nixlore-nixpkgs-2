From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qt 5.15.10
Date: Sun, 13 Aug 2023 05:18:01 +0000
Message-ID: <248362.c1676231721@nixpkgs.nixlore.dev>
In-Reply-To: <248362@nixpkgs.nixlore.dev>
References: <248362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248362#issuecomment-1676231721
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says e9b39616ec078addaf9cf23d175eff2506559ef7 broke `qt5.qtscript` on `staging-next` as:

```
$ nix build --no-link -f. -L qt5.qtscript
qtscript> qmakePrePhase
qtscript> qtPreHook
qtscript> unpacking sources
qtscript> unpacking source archive /nix/store/87mjcxm5f22nb2i85rr9r3bqjlvvh89n-qtscript-4f8c35a
qtscript> source root is qtscript-4f8c35a
qtscript> patching sources
qtscript> applying patch /nix/store/qb3s26cvz21y87izab28454qh0k8y42k-qtscript.patch
qtscript> patching file src/3rdparty/javascriptcore/JavaScriptCore/wtf/Threading.h
qtscript> updateAutotoolsGnuConfigScriptsPhase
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
qtscript> error: could not find version 5.15.10 in .qmake.conf
qtscript> hint: check .qmake.conf and update the package version in Nixpkgs
error: builder for '/nix/store/a7wx340h66bw40vi8vkicr7bvlzh5z6j-qtscript-5.15.10.drv' failed with exit code 1;
```
