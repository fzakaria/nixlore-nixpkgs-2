From: "davidlenfesty" <davidlenfesty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 08 Mar 2022 19:09:58 +0000
Message-ID: <141883.c1062110925@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1062110925
X-GitHub-Login: davidlenfesty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran this today and it fails to build for me.

Tried to build a nix shell with:

```nix
{ pkgs ? import (builtins.fetchGit {                                                                                                                          
    name = "nixpkgs-qt6";                                                                                                                                     
    url = "https://github.com/milahu/nixpkgs/";                                                                                                               
    ref = "refs/heads/qt-6-init";                                                                                                                             
    rev = "5788ed07598872509240100f722aad4eef88e2ce";                                                                                                         
  }) {}                                                                                                                                                       
}:                                                                                                                                                            
                                                                                                                                                              
with pkgs;                                                                                                                                                    
mkShell {                                                                                                                                                     
  buildInputs = with python310Packages; [                                                                                                                     
    pyside6                                                                                                                                                   
  ];                                                                                                                                                          
}
```

Results in:
```
these derivations will be built:
  /nix/store/65qxjv59wla2yysw8wrfdk4f69z7gdyp-pyside6-6.2.2.drv
building '/nix/store/65qxjv59wla2yysw8wrfdk4f69z7gdyp-pyside6-6.2.2.drv'...
qtPreHook
unpacking sources
unpacking source archive /nix/store/ppwj8278d7yzqcvz909crdxdjbiafz2f-pyside-setup-opensource-src-6.2.2.tar.xz
source root is pyside-setup-opensource-src-6.2.2
setting SOURCE_DATE_EPOCH to timestamp 1638409702 of file pyside-setup-opensource-src-6.2.2/sources/shiboken6/data/docgenerator.1
patching sources
applying patch /nix/store/3j0ri158pik1c9kzzf3b0ak1g9glzr0x-dont_ignore_optional_modules.patch
patching file sources/pyside6/cmake/PySideHelpers.cmake
configuring
no configure script, doing nothing
building
build flags: -j16 -l16
ninja: error: loading 'build.ninja': No such file or directory
builder for '/nix/store/65qxjv59wla2yysw8wrfdk4f69z7gdyp-pyside6-6.2.2.drv' failed with exit code 1
error: build of '/nix/store/65qxjv59wla2yysw8wrfdk4f69z7gdyp-pyside6-6.2.2.drv' failed
```

Still pretty new with nix so this may also be me doing something wrong and be completely irrelevant.
