From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: 0.8.1 -> 0.8.2
Date: Sat, 21 Jan 2023 07:32:59 +0000
Message-ID: <210713.r1264598773@nixpkgs.nixlore.dev>
In-Reply-To: <210713@nixpkgs.nixlore.dev>
References: <210713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210713#pullrequestreview-1264598773
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Minor update, tested build locally and inspecting the outcome, nothing weird to declare.

```
$ nix-build -A libucl https://github.com/r-ryantm/nixpkgs/archive/72e09e90547d4597750025b4a975ba9e308e8ab2.tar.gz
...
/nix/store/x3sb60xvkknb8y2qfzyiq1cidmnglwqs-libucl-0.8.2
$ tree result
result                                                                                                             
├── include                                                                                                        
│   ├── ucl++.h                                                                                                    
│   └── ucl.h                                                                                                      
├── lib                                                                                                            
│   ├── libucl.la                                                                                                  
│   ├── libucl.so -> libucl.so.5.1.0                                                                               
│   ├── libucl.so.5 -> libucl.so.5.1.0                                                                             
│   ├── libucl.so.5.1.0                                                                                            
│   └── pkgconfig                                                                                                  
│       └── libucl.pc                                                                                              
└── share                                                                                                          
    └── man                                                                                                        
        └── man3                                                                                                   
            └── libucl.3.gz
```

Built also hikari (which relies on this) from the same branch:

```
$ nix-build -A hikari https://github.com/r-ryantm/nixpkgs/archive/72e09e90547d4597750025b4a975ba9e308e8ab2.tar.gz
$ ldd result/bin/hikari|grep ucl
        libucl.so.5 => /nix/store/x3sb60xvkknb8y2qfzyiq1cidmnglwqs-libucl-0.8.2/lib/libucl.so.5 (0x00007fb907410000)
# ./result/bin/hikari
```

Also made some config changes, to hikari's config, no smoke. I'm inclined to let this through.

Reviewed-by: jpotier <jpotier@users.noreply.github.com>
