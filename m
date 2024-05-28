From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentoonz broken by upstream openblas
Date: Tue, 28 May 2024 17:21:50 +0000
Message-ID: <174137.c2135760964@nixpkgs.nixlore.dev>
In-Reply-To: <174137@nixpkgs.nixlore.dev>
References: <174137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174137#issuecomment-2135760964
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also can’t compile opentoonz (but I get a compilation error):
```
/build/source/toonz/sources/include/tthreadmessage.h: In constructor 'TThread::Mutex::Mutex()':
/build/source/toonz/sources/include/tthreadmessage.h:87:37: warning: 'QMutex::QMutex(RecursionMode)' is deprecated: Use QRecursiveMutex instead of a recursive QMutex [-Wdeprecated-declarations]
   87 |   Mutex() : QMutex(QMutex::Recursive) {}
      |                                     ^
In file included from /nix/store/872qvykamikx33ljkckvn0a8n7r7xpcz-qtbase-5.15.12-dev/include/QtCore/QMutex:1,
                 from /build/source/toonz/sources/include/tthreadmessage.h:12:
/nix/store/872qvykamikx33ljkckvn0a8n7r7xpcz-qtbase-5.15.12-dev/include/QtCore/qmutex.h:159:14: note: declared here
  159 |     explicit QMutex(RecursionMode mode);
      |              ^~~~~~
[  7%] Building CXX object tnzcore/CMakeFiles/tnzcore.dir/__/common/trop/terodilate.cpp.o
In file included from /build/source/toonz/sources/include/tcg/tcg_hash.h:3,
                 from /build/source/toonz/sources/common/trop/borders_extractor.hpp:12,
                 from /build/source/toonz/sources/common/trop/borders_extractor.h:100,
                 from /build/source/toonz/sources/common/trop/tdespeckle.cpp:14:
/build/source/toonz/sources/include/tcg/hash.h: At global scope:
/build/source/toonz/sources/include/tcg/hash.h:37:50: error: declaration of 'typedef typename tcg::list<tcg::hash<K, T, Hash_functor>::BucketNode>::size_t tcg::hash<K, T, Hash_functor>::size_t' changes meaning>
   37 |   typedef typename tcg::list<BucketNode>::size_t size_t;
      |                                                  ^~~~~~
/build/source/toonz/sources/include/tcg/hash.h:28:5: note: used here to mean 'typedef long unsigned int size_t'
   28 |     size_t m_prev;
      |     ^~~~~~
In file included from /nix/store/b0s2lkf593r3585038ws4jd3lylf2wdx-glibc-2.38-44-dev/include/wchar.h:35,
                 from /nix/store/cmr8qd8w64w8q0cbfc30p98z2pydc1k7-gcc-13.2.0/include/c++/13.2.0/cwchar:44,
                 from /nix/store/cmr8qd8w64w8q0cbfc30p98z2pydc1k7-gcc-13.2.0/include/c++/13.2.0/bits/postypes.h:40,
                 from /nix/store/cmr8qd8w64w8q0cbfc30p98z2pydc1k7-gcc-13.2.0/include/c++/13.2.0/bits/char_traits.h:42,
                 from /nix/store/cmr8qd8w64w8q0cbfc30p98z2pydc1k7-gcc-13.2.0/include/c++/13.2.0/string:42,
                 from /build/source/toonz/sources/include/tcommon.h:26,
                 from /build/source/toonz/sources/include/tutil.h:6,
                 from /build/source/toonz/sources/include/traster.h:6:
/nix/store/cmr8qd8w64w8q0cbfc30p98z2pydc1k7-gcc-13.2.0/lib/gcc/x86_64-unknown-linux-gnu/13.2.0/include/stddef.h:214:23: note: declared here
  214 | typedef __SIZE_TYPE__ size_t;
      |                       ^~~~~~
[  7%] Building CXX object tnzcore/CMakeFiles/tnzcore.dir/__/common/trop/tinvert.cpp.o
```
@chkno any news on this?

Compiled from b8697e57f10292a6165a20f03d2f42920dfaf973

**EDIT**

Oh, seems like I was using an older version that has been fixed in the meantime. https://github.com/opentoonz/opentoonz/issues/4738 Let’s try master!
