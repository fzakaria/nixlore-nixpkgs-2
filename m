From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: split debuginfod into its own output
Date: Tue, 13 Jun 2023 12:54:08 +0000
Message-ID: <235618.c1589256582@nixpkgs.nixlore.dev>
In-Reply-To: <235618@nixpkgs.nixlore.dev>
References: <235618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235618#issuecomment-1589256582
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so the problem I've spotted is basically override({ enableDebugInfod = true; }) generates the following .pc:

```
$ cat /nix/store/b214w1i9xi7y16arsr1fyhypwmwk0hp7-elfutils-0.189-dev/lib/pkgconfig/libdebuginfod.pc                                                                                                                           
prefix=/nix/store/a839cj2hnqld17jcmbma4vsgr2pphaiw-elfutils-0.189                                                                                                                                                                              
exec_prefix=${prefix}                                                                                                                                                                                                                          
libdir=/nix/store/a839cj2hnqld17jcmbma4vsgr2pphaiw-elfutils-0.189/lib                                                                                                                                                                          
includedir=/nix/store/b214w1i9xi7y16arsr1fyhypwmwk0hp7-elfutils-0.189-dev/include                                                                                                                                                              
                                                                                                                                                                                                                                               
Name: debuginfod                                                                                                                                                                                                                               
Description: elfutils library to query debuginfo files from debuginfod servers                                                                                                                                                                 
Version: 0.189                                                                                                                                                                                                                                 
URL: http://elfutils.org/                                                                                                                                                                                                                      
                                                                                                                                                                                                                                               
Libs: -L${libdir} -ldebuginfod                                                                                                                                                                                                                 
Cflags: -I${includedir}                                                                                                                                                                                                                        
```

The paths the file points to don't have the debuginfo libs or includes so gdb configure script fails.
