From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nodejs fix darwin build
Date: Tue, 03 Aug 2021 17:00:59 +0000
Message-ID: <132543.c892010181@nixpkgs.nixlore.dev>
In-Reply-To: <132543@nixpkgs.nixlore.dev>
References: <132543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132543#issuecomment-892010181
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update.
Weirdly enough the only way I can get it to detect the correct compiler version is by a manual override of the CXX env var
https://github.com/nodejs/node/blob/master/configure.py#L33

setting this in the derivation does not work though
```
CXX = "${clang_11}/bin/c++";
```

The only way I could do it was to have something like

```
postUnpack = ''
   CXX="${clang_11}/bin/c++";
   export CXX
''
```

I also tried adding `makeFlags` but it doesn't work.

I really don't understand why setting the environment variable at the derivation level does not work. Maybe CXX is a special name that can't be overridden in a simple derivation?

unfortunately though, the same error seems to persist using clang_11, so it might not be a clang version problem.

Here is the error for information

```
/nix/store/rx4zyp64rr8jcls6pxmmy31n6gdawxx3-libcxx-10.0.1-dev/include/c++/v1/cmath:325:9: error: no member named 'isless' in the global namespace
using ::isless;
      ~~^
/nix/store/rx4zyp64rr8jcls6pxmmy31n6gdawxx3-libcxx-10.0.1-dev/include/c++/v1/cmath:326:9: error: no member named 'islessequal' in the global namespace
using ::islessequal;
      ~~^
/nix/store/rx4zyp64rr8jcls6pxmmy31n6gdawxx3-libcxx-10.0.1-dev/include/c++/v1/cmath:327:9: error: no member named 'islessgreater' in the global namespace
using ::islessgreater;
      ~~^
/nix/store/rx4zyp64rr8jcls6pxmmy31n6gdawxx3-libcxx-10.0.1-dev/include/c++/v1/cmath:328:9: error: no member named 'isunordered' in the global namespace
using ::isunordered;
      ~~^
/nix/store/rx4zyp64rr8jcls6pxmmy31n6gdawxx3-libcxx-10.0.1-dev/include/c++/v1/cmath:329:9: error: no member named 'isunordered' in the global namespace
using ::isunordered;
      ~~^
13 errors generated.
make[1]: *** [tools/v8_gypfiles/v8_libplatform.target.mk:159: /private/tmp/nix-build-nodejs-16.6.0.drv-1/node-v16.6.0/out/Release/obj.target/v8_libplatform/deps/v8/src/libplatform/default-foreground-task-runner.o] Error 1
rm 24ee869b1da501c083aada8b3df4e6fdf5eaf52a.intermediate
make: *** [Makefile:110: node] Error 2
```
