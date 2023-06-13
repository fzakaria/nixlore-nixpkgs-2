From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: split debuginfod into its own output
Date: Tue, 13 Jun 2023 12:22:35 +0000
Message-ID: <235618.c1589198300@nixpkgs.nixlore.dev>
In-Reply-To: <235618@nixpkgs.nixlore.dev>
References: <235618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235618#issuecomment-1589198300
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> -    ++ lib.optional enableDebuginfod (elfutils.override { enableDebuginfod = true; });
> +    ++ lib.optional enableDebuginfod (elfutils.override { enableDebuginfod = true; }).debuginfod;

Fwiw, this doesnt solve the problem, still getting 
```                                                                                                                                    
checking for libdebuginfod >= 0.179... no                                                                                                                                                                                                      
configure: error: "--with-debuginfod was given, but libdebuginfod is missing or unusable."            
```

Tried with autoreconfHook269.

```
$ echo $buildInputs                                                                                                                                                                                           
/nix/store/4hd4jjhnmkxc745d3ca48xkjp0svb033-ncurses-6.4-dev /nix/store/4p2mz1ir0dzcnyzkzlsb7jd3jfmkba1y-readline-8.2p1-dev /nix/store/amf1l89q7b10vxdi4svamxi55yp3mvna-gmp-with-cxx-6.2.1-dev /nix/store/w4b6zkk4inxck8w904aigsh6sm1gyfi3-mpfr\
-4.2.0-dev /nix/store/v2ih2chpb47kmmdj8jga2asp3iaqgkgn-expat-2.5.0-dev /nix/store/yqd7xbwkwnj6g3bxw8vfsx42l50iqriv-libipt-2.0.5 /nix/store/w99lhkib7z3hx9lcmlz17apzcm1qpsr7-zlib-1.2.13-dev /nix/store/dzfh5wzcgs2jyk2y6l9ay6m5ds936n2b-zstd-1\
.5.5-dev /nix/store/civgvncfva22yszmq47ikx2dmy95mnf2-source-highlight-3.1.9-dev /nix/store/5a457g4zr7q11b4mz0ifc9z88kwcp8g7-python3-3.10.12 /nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod                              
```

Maybe its because it is burried in there:

```
$ find /nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/                                                                                                                       
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/                                                                                                                                                               
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/a839cj2hnqld17jcmbma4vsgr2pphaiw-elfutils-0.189                                                                                                                
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/a839cj2hnqld17jcmbma4vsgr2pphaiw-elfutils-0.189/lib                                                                                                            
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/a839cj2hnqld17jcmbma4vsgr2pphaiw-elfutils-0.189/lib/libdebuginfod.so.1                                                                                         
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/a839cj2hnqld17jcmbma4vsgr2pphaiw-elfutils-0.189/lib/libdebuginfod.so                                                                                           
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/a839cj2hnqld17jcmbma4vsgr2pphaiw-elfutils-0.189/lib/libdebuginfod-0.189.so                                                                                     
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/1ykjykd6m45ff8h0ay1rxq3gynjc1rg8-elfutils-0.189-bin                                                                                                            
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/1ykjykd6m45ff8h0ay1rxq3gynjc1rg8-elfutils-0.189-bin/bin                                                                                                        
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/1ykjykd6m45ff8h0ay1rxq3gynjc1rg8-elfutils-0.189-bin/bin/debuginfod                                                                                             
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/1ykjykd6m45ff8h0ay1rxq3gynjc1rg8-elfutils-0.189-bin/bin/debuginfod-find                                                                                        
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/b214w1i9xi7y16arsr1fyhypwmwk0hp7-elfutils-0.189-dev                                                                                                            
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/b214w1i9xi7y16arsr1fyhypwmwk0hp7-elfutils-0.189-dev/include                                                                                                    
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/b214w1i9xi7y16arsr1fyhypwmwk0hp7-elfutils-0.189-dev/include/elfutils                                                                                           
/nix/store/mk39f9yi6cpwcdlrx05ycaia0zaxk9qr-elfutils-0.189-debuginfod/nix/store/b214w1i9xi7y16arsr1fyhypwmwk0hp7-elfutils-0.189-dev/include/elfutils/debuginfod.h       
```

I believe this is due to lacking of pkg-config .pc file.
