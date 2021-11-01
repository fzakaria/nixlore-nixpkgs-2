From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mingw cross-compiler is broken when invoked outside of nix
Date: Mon, 01 Nov 2021 15:00:35 +0000
Message-ID: <144126.c956307114@nixpkgs.nixlore.dev>
In-Reply-To: <144126@nixpkgs.nixlore.dev>
References: <144126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144126#issuecomment-956307114
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `NIX_DEBUG=1` the compiler emits:
```
$ NIX_DEBUG=1 nix run -f ~/nixpkgs pkgsCross.mingwW64.stdenv.cc -c x86_64-w64-mingw32-cc hi.c
HARDENING: disabled flags: pie pic format stackprotector fortify strictoverflow
extra flags before to /nix/store/pwyviik8vc54mf1gdbh4gi0l4qw8snmw-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0/bin/x86_64-w64-mingw32-gcc:
  ''     
original flags to /nix/store/pwyviik8vc54mf1gdbh4gi0l4qw8snmw-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0/bin/x86_64-w64-mingw32-gcc:
  hi.c                                                                                        
extra flags after to /nix/store/pwyviik8vc54mf1gdbh4gi0l4qw8snmw-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0/bin/x86_64-w64-mingw32-gcc:
  -B/nix/store/kb99s91m3ah43bh785ana1h0anpy9a1y-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0-lib/x86_64-w64-mingw32/lib
  -B/nix/store/l2miwdlhsb80yzv6ghplcp3qc8c2ikp4-mingw-w64-x86_64-w64-mingw32-9.0.0/lib/                                                                                                      
  -idirafter                                                                                                                                                                                 
  /nix/store/1mmpln1vnzj7jhb4pj48aavgpbdfzlsx-mingw-w64-x86_64-w64-mingw32-9.0.0-dev/include
  -idirafter                                                                                                                                                                                 
  /nix/store/pwyviik8vc54mf1gdbh4gi0l4qw8snmw-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0/lib/gcc/x86_64-w64-mingw32/10.3.0/include-fixed
  -B/nix/store/ns64vr3cx6hfxz03r49749md22z4pp55-x86_64-w64-mingw32-stage-final-gcc-debug-wrapper-10.3.0/bin/                                                               
  -L/nix/store/l2miwdlhsb80yzv6ghplcp3qc8c2ikp4-mingw-w64-x86_64-w64-mingw32-9.0.0/lib                                                                                                       
  -L/nix/store/kb99s91m3ah43bh785ana1h0anpy9a1y-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0-lib/x86_64-w64-mingw32/lib
HARDENING: disabled flags: relro pie bindnow
extra flags before to /nix/store/40hb0cp3xl4cr14zxdp8lr5kf9lb594w-x86_64-w64-mingw32-binutils-2.35.1/bin/x86_64-w64-mingw32-ld:
  ''      
original flags to /nix/store/40hb0cp3xl4cr14zxdp8lr5kf9lb594w-x86_64-w64-mingw32-binutils-2.35.1/bin/x86_64-w64-mingw32-ld:                                                                  
  -plugin  
  /nix/store/pwyviik8vc54mf1gdbh4gi0l4qw8snmw-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0/libexec/gcc/x86_64-w64-mingw32/10.3.0/liblto_plugin.so                                         
  -plugin-opt=/nix/store/pwyviik8vc54mf1gdbh4gi0l4qw8snmw-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0/libexec/gcc/x86_64-w64-mingw32/10.3.0/lto-wrapper                                  
  -plugin-opt=-fresolution=/tmp/ccJ4R7Gd.res
  -plugin-opt=-pass-through=-lmingw32
  -plugin-opt=-pass-through=-lgcc
  -plugin-opt=-pass-through=-lgcc_eh
  -plugin-opt=-pass-through=-lmoldname
  -plugin-opt=-pass-through=-lmingwex
  -plugin-opt=-pass-through=-lmsvcrt
  -plugin-opt=-pass-through=-lmcfgthread
  -plugin-opt=-pass-through=-ladvapi32
  -plugin-opt=-pass-through=-lshell32
  -plugin-opt=-pass-through=-luser32                                                          
  -plugin-opt=-pass-through=-lkernel32                                                                                                                                                       
  -plugin-opt=-pass-through=-lmingw32
  -plugin-opt=-pass-through=-lgcc                                                                                                                                                            
  -plugin-opt=-pass-through=-lgcc_eh      
  -plugin-opt=-pass-through=-lmoldname  
  -plugin-opt=-pass-through=-lmingwex                                                                                                                                                        
  -plugin-opt=-pass-through=-lmsvcrt                                                          
  -m                                                                                                                                                                                         
  i386pep
  -Bdynamic                                                                                                                                                                                  
  /nix/store/l2miwdlhsb80yzv6ghplcp3qc8c2ikp4-mingw-w64-x86_64-w64-mingw32-9.0.0/lib/crt2.o   
  /nix/store/l2miwdlhsb80yzv6ghplcp3qc8c2ikp4-mingw-w64-x86_64-w64-mingw32-9.0.0/lib/crtbegin.o                                             
  -L/nix/store/l2miwdlhsb80yzv6ghplcp3qc8c2ikp4-mingw-w64-x86_64-w64-mingw32-9.0.0/lib                                                                                                       
  -L/nix/store/kb99s91m3ah43bh785ana1h0anpy9a1y-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0-lib/x86_64-w64-mingw32/lib                                                                   
  -L/nix/store/kb99s91m3ah43bh785ana1h0anpy9a1y-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0-lib/x86_64-w64-mingw32/lib                                                                   
  -L/nix/store/l2miwdlhsb80yzv6ghplcp3qc8c2ikp4-mingw-w64-x86_64-w64-mingw32-9.0.0/lib      
  -L/nix/store/ns64vr3cx6hfxz03r49749md22z4pp55-x86_64-w64-mingw32-stage-final-gcc-debug-wrapper-10.3.0/bin                                                                                  
  -L/nix/store/pwyviik8vc54mf1gdbh4gi0l4qw8snmw-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0/lib/gcc/x86_64-w64-mingw32/10.3.0            
  -L/nix/store/pwyviik8vc54mf1gdbh4gi0l4qw8snmw-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0/lib/gcc/x86_64-w64-mingw32/10.3.0/../../../../x86_64-w64-mingw32/lib/../lib
  -L/nix/store/pwyviik8vc54mf1gdbh4gi0l4qw8snmw-x86_64-w64-mingw32-stage-final-gcc-debug-10.3.0/lib/gcc/x86_64-w64-mingw32/10.3.0/../../../../x86_64-w64-mingw32/lib                         
  /tmp/ccxjax6G.o                                                                                                                                                                            
  -lmingw32                                 
  -lgcc                                                                                                                                                                                      
  -lgcc_eh
  -lmoldname                                                                                                                                                                                 
  -lmingwex
  -lmsvcrt                                                                                                                                                                                   
  -lmcfgthread                                                                                                                                                                               
  -ladvapi32                                
  -lshell32                          
  -luser32                       
  -lkernel32                        
  -lmingw32                           
  -lgcc                              
  -lgcc_eh                          
  -lmoldname                            
  -lmingwex                           
  -lmsvcrt                           
  /nix/store/l2miwdlhsb80yzv6ghplcp3qc8c2ikp4-mingw-w64-x86_64-w64-mingw32-9.0.0/lib/crtend.o 
extra flags after to /nix/store/40hb0cp3xl4cr14zxdp8lr5kf9lb594w-x86_64-w64-mingw32-binutils-2.35.1/bin/x86_64-w64-mingw32-ld:                                                               
  ''                                 
/nix/store/40hb0cp3xl4cr14zxdp8lr5kf9lb594w-x86_64-w64-mingw32-binutils-2.35.1/bin/x86_64-w64-mingw32-ld: cannot find -lmcfgthread                                                           
collect2: error: ld returned 1 exit status
```
