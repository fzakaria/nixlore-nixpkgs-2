From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minixml: 3.2 -> 3.3
Date: Fri, 28 Jan 2022 18:03:16 +0000
Message-ID: <149831.c1024477772@nixpkgs.nixlore.dev>
In-Reply-To: <149831@nixpkgs.nixlore.dev>
References: <149831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149831#issuecomment-1024477772
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be the case, builds on `HEAD^` (after rebasing onto master).

The failure:

```
[100%] Linking CXX shared module yoshimi_lv2.so
[100%] Built target yoshimi_lv2
[100%] Linking CXX executable yoshimi
/nix/store/a362w9x73720j18cn0g7451a2jfwvjbd-binutils-2.35.2/bin/ld: CMakeFiles/yoshimi.dir/Interface/InterChange.cpp.o: undefined reference to symbol 'sem_post@@GLIBC_2.2.5'
/nix/store/a362w9x73720j18cn0g7451a2jfwvjbd-binutils-2.35.2/bin/ld: /nix/store/saw6nkqqqfx5xm1h5cpk7gxnxmw9wk47-glibc-2.33-62/lib/libpthread.so.0: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/yoshimi.dir/build.make:1458: yoshimi] Error 1
make[1]: *** [CMakeFiles/Makefile2:103: CMakeFiles/yoshimi.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```
