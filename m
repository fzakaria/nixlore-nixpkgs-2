From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Wed, 12 Oct 2022 09:56:47 +0000
Message-ID: <191357.c1275904700@nixpkgs.nixlore.dev>
In-Reply-To: <191357@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#issuecomment-1275904700
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've forgot to and `stdenv` in arguments. With that, it breaks with the same error as with `gcc11Stdenv`:
```
kwin> [ 18%] Building CXX object src/kcmkwin/kwinrules/CMakeFiles/KWinRulesObjects.dir/rulebooksettingsbase.cpp.o                                                                                                                                                               
kwin> /nix/store/rawg9zckx9abjp98lzn7wdf7pmmhgkxs-binutils-2.39/bin/ld: CMakeFiles/kdecorationprivatedeclarative.dir/previewbridge.cpp.o: in function `QtPrivate::QFunctorSlotObject<KDecoration2::Preview::PreviewBridge::configure(QQuickItem*)::{lambda()#2}, 0, QtPrivate::List<>, void>::impl(int, QtPrivate::QSlotObjectBase*, QObject*, void**, bool*)':                                                                                                                                                                                                 
kwin> previewbridge.cpp:(.text+0xa8): undefined reference to `__aarch64_ldadd4_acq_rel'                                                                                                                                                                                         
kwin> /nix/store/rawg9zckx9abjp98lzn7wdf7pmmhgkxs-binutils-2.39/bin/ld: previewbridge.cpp:(.text+0xcc): undefined reference to `__aarch64_ldadd4_acq_rel'                                                                                                                       
kwin> /nix/store/rawg9zckx9abjp98lzn7wdf7pmmhgkxs-binutils-2.39/bin/ld: previewbridge.cpp:(.text+0xf0): undefined reference to `__aarch64_ldadd4_acq_rel'                                                                                                                       
kwin> /nix/store/rawg9zckx9abjp98lzn7wdf7pmmhgkxs-binutils-2.39/bin/ld: CMakeFiles/kdecorationprivatedeclarative.dir/previewbridge.cpp.o: in function `KDecoration2::Preview::PreviewBridge::createFactory()':                                                                  
kwin> previewbridge.cpp:(.text+0x220): undefined reference to `__aarch64_ldadd4_acq_rel'                                                                                                                                                                                        
kwin> /nix/store/rawg9zckx9abjp98lzn7wdf7pmmhgkxs-binutils-2.39/bin/ld: previewbridge.cpp:(.text+0x2e4): undefined reference to `__aarch64_ldadd4_acq_rel'                                                                                                                      
kwin> /nix/store/rawg9zckx9abjp98lzn7wdf7pmmhgkxs-binutils-2.39/bin/ld: CMakeFiles/kdecorationprivatedeclarative.dir/previewbridge.cpp.o:previewbridge.cpp:(.text+0x32c): more undefined references to `__aarch64_ldadd4_acq_rel' follow                                        
kwin> collect2: error: ld returned 1 exit status                                                                                                                                                                                                                                
```
I would guess that switching to GCC 11 would require to rebuild all libraries anyway...
