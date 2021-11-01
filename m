From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mingw cross-compiler is broken when invoked outside of nix
Date: Mon, 01 Nov 2021 15:12:59 +0000
Message-ID: <144126.c956319180@nixpkgs.nixlore.dev>
In-Reply-To: <144126@nixpkgs.nixlore.dev>
References: <144126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144126#issuecomment-956319180
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant flags do appear to be set correctly:
```
$ nix repl ~/nixpkgs
nix-repl> pkgsCross.mingwW64.stdenv.cc.cc.EXTRA_LDFLAGS_FOR_TARGET
[ "-Wl,-L/nix/store/5jvi65bynl0zmkcwmqi5xqw9rmi9h82w-mingw-w64-x86_64-w64-mingw32-9.0.0/lib" "-Wl,-rpath,/nix/store/5jvi65bynl0zmkcwmqi5xqw9rmi9h82w-mingw-w64-x86_64-w64-mingw32-9.0.0/lib" "-Wl,-rpath-link,/nix/store/5jvi65bynl0zmkcwmqi5xqw9rmi9h82w-mingw-w64-x86_64-w64-mingw32-9.0.0/lib" "-Wl,-L/nix/store/y2rhkkspqcbpmjald1sf1p23vhnliraf-mcfgthreads-x86_64-w64-mingw32-git/lib" "-Wl,-rpath,/nix/store/y2rhkkspqcbpmjald1sf1p23vhnliraf-mcfgthreads-x86_64-w64-mingw32-git/lib" "-Wl,-rpath-link,/nix/store/y2rhkkspqcbpmjald1sf1p23vhnliraf-mcfgthreads-x86_64-w64-mingw32-git/lib" ]

nix-repl> pkgsCross.mingwW64.stdenv.cc.cc.depsTargetTarget         
[ «derivation /nix/store/4mfk2hzwjpk7yv632j5di63bxhm4qrcn-mcfgthreads-x86_64-w64-mingw32-git.drv» ]
```

However, I don't understand how these flags could possibly apply at `cc`'s runtime; they appear to only be respected by `gcc`'s `builder.sh`.
