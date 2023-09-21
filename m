From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: replaceStdenv & pyhton & old gccStdenv & gcc10Stdenv
Date: Thu, 21 Sep 2023 03:53:29 +0000
Message-ID: <256433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256433
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hi there,

Lately I can't get python packages with an old stdenv. Specifically, see the following example:
```
let                                                                                                                                                                                                                                          
  gcc10pkgs = import <nixpkgs> {                                                                                                                                                                                                             
    #system = "x86-64-linux";                                                                                                                                                                                                                
    config.replaceStdenv = {pkgs}: pkgs.gcc10Stdenv;                                                                                                                                                                                         
    config.allowUnfree = true;                                                                                                                                                                                                               
    overlays = [                                                                                                                                                                                                                             
      (self: super: rec {                                                                                                                                                                                                                    
        python3 = super.python3.override {                                                                                                                                                                                                   
          packageOverrides = self2: super2: {                                                                                                                                                                                                                                                                                                                                                                                                                    
            versioneer = super2.versioneer.overridePythonAttrs(old: {                                                                                                                                                                        
              src = super.fetchFromGitHub {                                                                                                                                                                                                  
                owner = "python-versioneer";                                                                                                                                                                                                 
                repo = "python-versioneer";                                                                                                                                                                                                  
                rev = "refs/tags/${old.version}";                                                                                                                                                                                            
                hash = "sha256-3b7Wfhd24Vym5XCeN/M1832Q1VzvlWi3quTRaZrID2s=";                                                                                                                                                                
              };                                                                                                                                                                                                                             
            });                                                                                                                                                                                                                              
          };                                                                                                                                                                                                                                 
        };                                                                                                                                                                                                                                   
      })                                                                                                                                                                                                                                     
    ];                                                                                                                                                                                                                                       
  };                                                                                                                                                                                                                                         
in gcc10pkgs.python3.pkgs.scipy 
```
```
$ nix-shell ./test-shell.nix --show-trace                                                                                                                                                                  
this path will be fetched (0.00 MiB download, 189.20 MiB unpacked):                                                                                                                                                                          
  /nix/store/apcxx1yaqad8ap0z3163j4hvdayc1dg1-source                                                                                                                                                                                         
copying path '/nix/store/apcxx1yaqad8ap0z3163j4hvdayc1dg1-source' from 'http://abel'...                                                                                                                                                      
Sourcing python-remove-tests-dir-hook                                                                                                                                                                                                        
Sourcing python-catch-conflicts-hook.sh                                                                                                                                                                                                      
Sourcing python-remove-bin-bytecode-hook.sh                                                                                                                                                                                                  
Sourcing pypa-build-hook                                                                                                                                                                                                                     
Using pypaBuildPhase                                                                                                                                                                                                                         
Sourcing pypa-install-hook                                                                                                                                                                                                                   
Using pypaInstallPhase                                                                                                                                                                                                                       
Sourcing python-imports-check-hook.sh                                                                                                                                                                                                        
Using pythonImportsCheckPhase                                                                                                                                                                                                                
Sourcing python-namespaces-hook                                                                                                                                                                                                              
Sourcing python-catch-conflicts-hook.sh                                                                                                                                                                                                      
Sourcing pytest-check-hook                                                                                                                                                                                                                   
                                                                                                                                                                                                                                      
[nix-shell:~/flakes/modules/elk]$ cc -v                                                                                                                                                                                                      
Using built-in specs.                                                                                                                                                                                                                        
COLLECT_GCC=/nix/store/6j2m4snpz64szv4wsblswng8014326ah-gfortran-12.3.0/bin/gcc                                                                                                                                                              
COLLECT_LTO_WRAPPER=/nix/store/6j2m4snpz64szv4wsblswng8014326ah-gfortran-12.3.0/libexec/gcc/x86_64-unknown-linux-gnu/12.3.0/lto-wrapper                                                                                                      
Target: x86_64-unknown-linux-gnu                                                                                                                                                                                                             
Configured with: ../gcc-12.3.0/configure --prefix=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gfortran-12.3.0 --with-gmp-include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gmp-6.3.0-dev/include --with-gmp-lib=/nix/store/eeeeeeeeeeeeeee\
eeeeeeeeeeeeeeeee-gmp-6.3.0/lib --with-mpfr-include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpfr-4.2.1-dev/include --with-mpfr-lib=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpfr-4.2.1/lib --with-mpc=/nix/store/eeeeeeeeeeeeeeeeeeee\
eeeeeeeeeeee-libmpc-1.3.1 --with-native-system-header-dir=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.37-8-dev/include --with-build-sysroot=/ --program-prefix= --enable-lto --disable-libstdcxx-pch --without-included-gettext --wi\
th-system-zlib --enable-static --enable-languages=fortran --disable-multilib --enable-plugin --disable-libcc1 --with-isl=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-isl-0.20 --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-g\
nu --target=x86_64-unknown-linux-gnu                                                                                                                                                                                                         
Thread model: posix                                                                                                                                                                                                                          
Supported LTO compression algorithms: zlib                                                                                                                                                                                                   
gcc version 12.3.0 (GCC)    
```So this should provide gcc 10.x not 12.3 I believe. This was working in the past but seems to be broken now. Any ideas?

Btw, versioneer hash is wrong in the master, it changed somehow no idea why/how.

thnx.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256433
