From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mingw cross-compiler is broken when invoked outside of nix
Date: Sun, 26 May 2024 20:40:47 +0000
Message-ID: <144126.c2132389758@nixpkgs.nixlore.dev>
In-Reply-To: <144126@nixpkgs.nixlore.dev>
References: <144126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144126#issuecomment-2132389758
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-lmcfgthread` gets added by `gcc`'s own upstream driver the this threading model is selected at ./configure time with:

```
gcc/config/mingw/mingw32.h-#if TARGET_USING_MCFGTHREAD
gcc/config/mingw/mingw32.h:#define MCFGTHREAD_SPEC  " -lmcfgthread -lkernel32 -lntdll "
gcc/config/mingw/mingw32.h-#else
gcc/config/mingw/mingw32.h-#define MCFGTHREAD_SPEC  ""
gcc/config/mingw/mingw32.h-#endif
```

`nixpkgs` piece that enables it is hidden in `pkgs/development/compilers/gcc/common/configure-flags.nix`:

```
      "--enable-threads=${if targetPlatform.isUnix then "posix"
                          else if targetPlatform.isWindows then (threadsCross.model or "win32")
                          else "single"}"
```

You might want to try `win32` or `single` threading model instead to avoid extra library dependency.
